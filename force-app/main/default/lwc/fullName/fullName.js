import { LightningElement, track } from "lwc";

export default class FullName extends LightningElement {
  firstName = "";
  lastName = "";
  myFullName = "";

  @track fullNameStack = [];

  handleInputChange(e) {
    let inputField = e.target.name;
    if (inputField == "firstName") {
      this.firstName = e.target.value;
    } else if (inputField == "lastName") {
      this.lastName = e.target.value;
    }
  }

  handleShowFullName() {
    this.myFullName = `${this.firstName} ${this.lastName}`;
    if (!this.fullNameStack.includes(this.myFullName)) {
      this.fullNameStack.push(this.myFullName);
    }
  }

  handleClear() {
    this.myFullName = "";
  }

  handleClearList() {
    this.fullNameStack = [];
  }
}
