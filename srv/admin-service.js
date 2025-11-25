const cds=require('@sap/cds');
const { message } = require('@sap/cds/lib/log/cds-error');
const { SELECT, UPDATE, INSERT } = require('@sap/cds/lib/ql/cds-ql');
// class AdminService extends cds.ApplicationService{
//     init(){
//         const {Authors}=this.entities;
//         this.before(['CREATE','UPDATE'],Authors,this.validateLifeData);
//         return super.init();
//     }
//     validateLifeData(req){
//         const {dateOfBirth,dateOfDeath}=req.data;
//         if(!dateOfBirth || !dateOfDeath){
//             return;
//         }
//         const birth=new Date(dateOfBirth);
//         const dead=new Date(dateOfDeath);
//         if(dead<birth){
//             req.error(`The date of death (${dead}) is before rthe date of birth (${birth}). `)
//         }
//     }
// }
// module.exports=AdminService
module.exports=cds.service.impl(async function (srv) {
     if (srv.name === 'AdminService') {
     const {Books,Orders}=srv.entities;
     //Action handler for placing order
    srv.on('orderBook',async (req)=>{
        const{bookId,quantity}=req.data;
        //validate the input data
        if(!bookId || !quantity || quantity<=0){
            return req.reject(400,'Invalid order request:missing bookId or quantity')
        }
        // fetch the book based on provided booksId
        const book=await SELECT.one.from(Books).where({ID:bookId});
        if(!book){
            return req.reject(404,`Book ${bookId} not found`)
        }
        // check if there's enough stock
        if(book.stock<quantity){
            return req.reject(400,`Not enough stock.Only ${book.stock} copies available`)
        }
        // Automatically update the stock by decresing the quantity
        await UPDATE(Books).set({stock:{'-=':quantity}}).where({ID:bookId});
        //create order entry in Orders table
        const [order]=await INSERT.into(Orders).entries({
            book_ID: bookId,
            quantity,
            title:book.title,
            price:book.price,
            orderedAt:new Date().toISOString()
        });
        return {
            message:`Order placed for ${quantity} copies of "${book.title}"`,
            orderID:order.ID,
            bookDetails:{
                book_ID:bookId,
                title:book.title,
                price:book.price,
                quantity,
                orderedAt:new Date().toISOString()
            }
        }
    })
}
})