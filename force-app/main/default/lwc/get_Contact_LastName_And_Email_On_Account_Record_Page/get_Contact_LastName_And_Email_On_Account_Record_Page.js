import { LightningElement, api, wire, track } from "lwc";
import getRelatedContact from "@salesforce/apex/AccountLWC.getRelatedContact";

const COLUMNS = [
  { label: "LastName", fieldName: "LastName", type: "text" },
  { label: "Email", fieldName: "Email", type: "text" }
];

export default class Get_Contact_LastName_And_Email_On_Account_Record_Page extends LightningElement {
  @api recordId;

  @track columns = COLUMNS;
  @track newObj = [];
  @track emailList = [];

  @wire(getRelatedContact, { recordId: "$recordId" })
  myFunction({ data, error }) {
    if (data) {
      for (let ele of data) {
        if (ele.Email && !this.emailList.includes(ele.Email)) {
          this.newObj = [...this.newObj, ele];
          this.emailList = [...this.emailList, ele.Email];
        }
      }
    } else if (error) {
      console.log(error);
    }
  }
}
