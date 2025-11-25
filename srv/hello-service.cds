// using com.sap.learning as db from '../db/schema';
// service AdminService@(path:'/admin') {
//    entity Authors as projection on db.Authors;
//     entity Books as projection on db.Books;
//     entity Orders as projection on db.Orders;

//     action orderBook(bookId:String,quantity:Integer) returns String;
// }   
service HelloService{
    function sayHello(name:String) returns String;
    
}