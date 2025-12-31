import { LightningElement, wire, track } from "lwc";
import getAccountRelatedContactAndHighestAmountOpp from "@salesforce/apex/AccountLWC.getAccountRelatedContactAndHighestAmountOpp";

let COLUMNS = [
  {
    label: "Account Name",
    fieldName: "accountName",
    type: "text"
  },
  {
    label: "Highest Amount of Opportunity",
    fieldName: "highestAmountOfOpportunity",
    type: "text"
  },
  {
    label: "Most Recent Contact",
    fieldName: "mostRecentContact",
    type: "text"
  }
];

export default class SearchAccountByLetter extends LightningElement {
  letters = [
    "A",
    "B",
    "C",
    "D",
    "E",
    "F",
    "G",
    "H",
    "I",
    "J",
    "K",
    "L",
    "M",
    "N",
    "O",
    "P",
    "Q",
    "R",
    "S",
    "T",
    "U",
    "V",
    "W",
    "X",
    "Y",
    "Z",
    "Other",
    "All"
  ];

  @track argument = "";
  @track columns = COLUMNS;

  handleLetterClick(e) {
    this.argument = e.target.textContent;
  }

  @track newArray = [];

  @wire(getAccountRelatedContactAndHighestAmountOpp, { letter: "$argument" })
  myFunction({ data, error }) {
    if (data) {
      console.log(data);
      this.newArray = [];
      for (let i = 0; i < data.length; i++) {
        let newObj = {
          accountName: data[i][0],
          highestAmountOfOpportunity: data[i][1],
          mostRecentContact: data[i][2]
        };
        this.newArray.push(newObj);
      }
      if (error) {
        console.log(error);
      }
    }
  }
}
