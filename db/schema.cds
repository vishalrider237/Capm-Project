namespace com.sap.learning;
using { cuid,managed ,sap.common.CodeList,Country,Currency} from '@sap/cds/common';

entity Books:cuid,managed{
    title: String(255) @mandatory;
    author: Association to Authors @mandatory @assert.target ;
    stock:Integer;
    isHardCover: Boolean;
    price: Price;
}
type Price{
    amount: Decimal default 0;
    currency: Currency;
}
entity Authors:cuid,managed{
    name: String(100) @mandatory;
    dateOfBirth: Date;
    dateOfDeath: Date;
    // books: Association to many Books on books.author=$self;
}
entity Orders:cuid,managed{
    book:Association to Books @mandatory @assert.target;
    title:String(111) @mandatory;
    price:Decimal(9, 2) @mandatory;
    quantity:Integer default 1 @mandatory;
    orderedAt:DateTime @mandatory;
}
// aspect managed{
//     createdAt: Timestamp ;@cds.on.insert: $now
//     createdBy:String(20); 
//     modifiedAt: Timestamp; @cds.on.insert: $now @cds.on.update: $now
//     modifiedBy: String(20);
// }
