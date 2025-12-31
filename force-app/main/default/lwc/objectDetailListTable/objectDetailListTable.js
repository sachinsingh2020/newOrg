import { LightningElement, track, wire } from "lwc";
import getAllObjectNames from "@salesforce/apex/ObjectUtil.getAllObjectNames";
import getTheObjectFields from "@salesforce/apex/ObjectUtil.getTheObjectFields";
import getTheObjectDetails from "@salesforce/apex/ObjectUtil.getTheObjectDetails";

export default class ObjectDetailListTable extends LightningElement {
  @track selectedValue = "";

  @track ObjectList = [];

  @track page1 = true;
  @track page2 = false;
  @track page3 = false;
  @track slicedNumberOfRecords = [];

  callTheFunction = () => {
    getAllObjectNames()
      .then((result) => {
        console.log(result);
        this.ObjectList = result.map((value) => {
          let newValue = value[0].toUpperCase() + value.slice(1);
          return { label: newValue, value: newValue };
        });
      })
      .catch((error) => {
        console.error("Error retrieving object names:", error);
      });
  };

  connectedCallback() {
    this.callTheFunction();
  }

  handleChange(event) {
    this.selectedValue = event.detail.value;
  }

  handleNextPage1() {
    const combobox = this.template.querySelector(".object-combobox");

    if (!this.selectedValue) {
      combobox.setCustomValidity("Please choose an object to proceed.");
      combobox.reportValidity();
    } else {
      this.page1 = false;
      this.page2 = true;
    }
  }

  @track fieldList = [];
  @track selectedFields = [];

  @wire(getTheObjectFields, { objectName: "$selectedValue" })
  myFunction({ data, error }) {
    if (data) {
      console.log(data);
      this.fieldList = data.map((value) => {
        let newValue = value[0].toUpperCase() + value.slice(1);
        return { label: newValue, value: newValue };
      });
    } else if (error) {
      console.log(error);
    }
  }

  handleFieldChange(e) {
    console.log("Event detail:", e.detail.value);
    this.selectedFields = e.detail.value;
  }

  handleBackPage2() {
    this.page1 = true;
    this.page2 = false;
  }

  @track finalShowCaseData = [];
  @track columns = [];
  @track actualSelectedFields = [];

  callTheObjectDetailsFunction = () => {
    console.log("in call the object details function");
    getTheObjectDetails({
      objectName: this.selectedValue,
      listOfFields: JSON.stringify(this.selectedFields)
    })
      .then((result) => {
        console.log("data of object: ", result);
        this.finalShowCaseData = result;
        this.slicedNumberOfRecords = this.finalShowCaseData.slice(0, 10);
        this.columns = this.selectedFields.map((field) => ({
          label: field,
          fieldName: field
        }));

        this.actualSelectedFields = this.selectedFields.map((field) => ({
          label: field,
          value: field
        }));
      })
      .catch((error) => {
        console.error("Error retrieving object details:", error);
      });
  };

  handleNextPage2() {
    const dualListbox = this.template.querySelector("lightning-dual-listbox");
    console.log(JSON.stringify(this.selectedFields));
    if (this.selectedFields.length === 0) {
      dualListbox.setCustomValidity(
        "Please select at least one field to proceed."
      );
      dualListbox.reportValidity();
    } else {
      dualListbox.setCustomValidity("");
      dualListbox.reportValidity();
      console.log("gonna call the fucntoin now");
      this.callTheObjectDetailsFunction();
      this.page2 = false;
      this.page3 = true;
    }
  }
  @track selectedFieldValue = "";

  handleSelectedFieldChange(event) {
    this.selectedFieldValue = event.detail.value;
  }

  handleSortTable() {
    if (!this.selectedFieldValue) {
      const combobox = this.template.querySelector(".object-combobox2");
      combobox.setCustomValidity("Please select a field to sort the table.");
      combobox.reportValidity();
      return;
    }

    const combobox = this.template.querySelector(".object-combobox2");
    combobox.setCustomValidity("");
    combobox.reportValidity();

    let sortedData = [...this.slicedNumberOfRecords];
    sortedData.sort((a, b) => {
      let valA = a[this.selectedFieldValue];
      let valB = b[this.selectedFieldValue];

      if (valA === undefined || valA === null) valA = "";
      if (valB === undefined || valB === null) valB = "";

      if (!isNaN(valA) && !isNaN(valB)) {
        return Number(valA) - Number(valB);
      } else {
        return valA.toString().localeCompare(valB.toString());
      }
    });

    this.slicedNumberOfRecords = sortedData;
  }

  @track numberOfRecordsToShow = 10;

  handleNumberOfRecords() {
    let count = parseInt(this.numberOfRecordsToShow, 10);

    if (isNaN(count) || count <= 0) {
      count = 10;
    }

    this.slicedNumberOfRecords = this.finalShowCaseData.slice(0, count);
  }

  handleRecordInputChange(event) {
    this.numberOfRecordsToShow = event.detail.value;
  }

  handleBackPage3() {
    this.page3 = false;
    this.page2 = true;
  }
}
