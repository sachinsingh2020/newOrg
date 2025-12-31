import { LightningElement, track, api } from "lwc";
import newFunction from "@salesforce/apex/AccountController.newFunction";

export default class RecordComponent extends LightningElement {
  @api accountName;
  @track accObj = {};
  @track found = false;

  @api handleEvent(e) {
    this.accountName = e.target.value;
    console.log(this.accountName);
    newFunction({
      str: this.accountName
    })
      .then((data) => {
        console.log(data);
        this.accObj.Id = data.Id;
        this.accObj.Name = data.Name;
        this.accObj.Rating = data.Rating;
        this.found = true;
      })
      .catch((error) => {
        console.log(error);
        this.found = false;
      });
  }
}
