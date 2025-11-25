using {BussinesPartner as my} from './external/BussinesPartner';

service BussinesPartnerService @(path:'/bussiness-partner-service'){
    entity Companies as projection on my.Companies{
        name1,emailAddress,phoneNumber,cellPhoneNumber,streetName,toUsers
    };
}