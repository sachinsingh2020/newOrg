import { LightningElement, track } from "lwc";
import createContact from "@salesforce/apex/ContactLWC.createContact";
import { ShowToastEvent } from "lightning/platformShowToastEvent";

export default class CreateContact extends LightningElement {
  firstName = "";
  lastName = "";
  email = "";

  textValue = "";

  @track isFlowVisible = false;
  @track finalStep = false;
  @track contactId = "";

  handleOnChange(e) {
    let val = e.target.name;
    if (val === "firstName") {
      this.firstName = e.target.value;
    } else if (val === "lastName") {
      this.lastName = e.target.value;
    } else if (val === "email") {
      this.email = e.target.value;
    }
  }

  handleCreateButton() {
    createContact({
      firstName: this.firstName,
      lastName: this.lastName,
      email: this.email
    })
      .then((data) => {
        console.log(data);
        this.textValue = "Hooray! Contact is Created!";
        this.isFlowVisible = true;
        this.contactId = data.Id;
      })
      .catch((error) => {
        console.error(error.body.message);
      });
  }

  get flowInputVariables() {
    return [
      {
        name: "ContactId",
        type: "String",
        value: this.contactId
      }
    ];
  }

  handleStatusChange(event) {
    if (event.detail.status === "FINISHED") {
      this.isFlowVisible = false;
      this.finalStep = true;

      this.dispatchEvent(
        new ShowToastEvent({
          title: "Success",
          message: "Contact Created",
          variant: "success"
        })
      );
    }
  }
}
