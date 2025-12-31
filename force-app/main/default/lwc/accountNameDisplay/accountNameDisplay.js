import { LightningElement, track, api, wire } from "lwc";
import func from "@salesforce/apex/AccountController.func";
// import { getRecord } from "lightning/uiRecordApi";

export default class AccountNameDisplay extends LightningElement {
  @api recordId;

  @track newObj = {};

  @wire(func, {
    recordId: "$recordId"
    // fields: ["Account.Name", "Account.Id", "Account.Type"]
  })
  jsFunc({ data, error }) {
    if (data) {
      this.newObj = data;
    } else if (error) {
      console.log(error);
    }
  }

  // @wire(getRecord, {
  //   recordId: "$recordId",
  //   fields: ["Account.Name", "Account.Id", "Account.Type"]
  // })
  // account;

  // get name() {
  //   return this.account.data ? this.account.data.fields.Name.value : "";
  // }

  // get id() {
  //   return this.account.data ? this.account.data.fields.Id.value : "";
  // }

  // get type() {
  //   return this.account.data ? this.account.data.fields.Type.value : "";
  // }

  // @wire(func_name, { param_name: value })
  // jsFunc({ data, error }) {
  //   if (data) {
  //     this.var = data;
  //   } else if (error) {
  //     console.log(error);
  //   }
  // }
}
