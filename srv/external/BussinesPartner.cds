/* checksum : 2307c3aaf633e9d8b8def379706e6bcb */
@cds.external : true
@m.IsDefaultEntityContainer : 'true'
service BussinesPartner {
  @cds.external : true
  @cds.persistence.skip : true
  entity Companies {
    key businessPartnerId : String(36) not null;
    name1 : String(225);
    name2 : String(225);
    name3 : String(225);
    name4 : String(225);
    emailAddress : String(241);
    phoneNumber : String(30);
    cellPhoneNumber : String(30);
    faxNumber : String(30);
    country : String(40);
    region : String(40);
    cityName : String(40);
    postalCode : String(40);
    streetName : String(128);
    toUsers : Association to many Users {  };
  };

  @cds.external : true
  @cds.persistence.skip : true
  entity Users {
    key businessPartnerId : String(36) not null;
    businessPartnerParentId : String(36);
    firstName : String(225);
    middleName : String(225);
    lastName : String(225);
    emailAddress : String(241);
    phoneNumber : String(30);
    cellPhoneNumber : String(30);
    faxNumber : String(30);
    country : String(40);
    region : String(40);
    cityName : String(40);
    postalCode : String(40);
    streetName : String(128);
    toCompany : Association to Companies {  };
  };
};

