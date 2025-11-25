
module.exports=cds.service.impl(async function(){
   const bupa=await cds.connect.to('BussinesPartner')
   this.on('READ','Companies',req=>{
    console.log("Forwarding query:",req.query);
    return bupa.run(req.query);
   })
})