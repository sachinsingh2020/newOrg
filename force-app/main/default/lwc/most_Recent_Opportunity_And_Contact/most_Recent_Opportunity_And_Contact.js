import { LightningElement, api, wire, track } from "lwc";
import getAccountRelatedOpporuntityAndContact from "@salesforce/apex/AccountLWC.getAccountRelatedOpporuntityAndContact";

export default class Most_Recent_Opportunity_And_Contact extends LightningElement {
  @api recordId;

  @track oppObject = {};
  @track contObject = {};

  @wire(getAccountRelatedOpporuntityAndContact, { recordId: "$recordId" })
  myFunction({ data, error }) {
    if (data) {
      this.oppObject = data[0];
      this.contObject = data[1];
    } else if (error) {
      console.log(error);
    }
  }

  // handleChange(event){
  //   funcName(){}
  // }
}
