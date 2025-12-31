import { LightningElement } from "lwc";

export default class ParentChild extends LightningElement {
  handleChange(event) {
    this.template.querySelector("c-record-component").handleEvent(event);
  }
}
