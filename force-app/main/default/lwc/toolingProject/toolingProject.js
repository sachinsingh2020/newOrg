import { LightningElement, track } from "lwc";
import getAllObjectNames from "@salesforce/apex/lwc_GetObjectNames.getAllObjectNames";
import getMetadataForObject from "@salesforce/apex/lwc_GetObjectNames.getMetadataForObject";

export default class ToolingProject extends LightningElement {
  @track selectedValue = "";
  @track ObjectList = [];

  @track page1 = true;
  @track page2 = false;

  @track metadata = {
    triggers: [],
    classes: [],
    validationRules: [],
    flows: []
  };

  @track isLoading = false;

  connectedCallback() {
    this.loadObjects();
  }

  loadObjects() {
    getAllObjectNames()
      .then((result) => {
        this.ObjectList = result.map((value) => {
          return { label: value, value: value };
        });
      })
      .catch((error) => {
        console.error("Error retrieving object names:", error);
      });
  }

  handleChange(event) {
    this.selectedValue = event.detail.value;
  }

  handleNextPage1() {
    if (!this.selectedValue) {
      alert("Please select an object.");
      return;
    }

    this.page1 = false;
    this.page2 = true;
    this.fetchMetadata();
  }

  handleBack() {
    this.page1 = true;
    this.page2 = false;
  }

  // Fetch metadata from Apex
  fetchMetadata() {
    this.isLoading = true;

    getMetadataForObject({ objectApiName: this.selectedValue })
      .then((result) => {
        this.metadata = result;
        this.isLoading = false;
      })
      .catch((error) => {
        this.isLoading = false;
        console.error("Error fetching metadata:", error);
      });
  }
}
