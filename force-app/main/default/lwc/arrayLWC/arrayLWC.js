import { LightningElement, track } from "lwc";

export default class ArrayLWC extends LightningElement {
  @track arraySachin = ["Apple", "Banana", "Grapes", "Orange", "Pineapple"];

  handleClick() {
    this.arraySachin.push("Mango");
  }
}
