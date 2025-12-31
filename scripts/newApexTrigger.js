import inquirer from "inquirer";
import { execSync } from "child_process";
import path from "path";

async function createTrigger() {
  try {
    // Step 1: Ask for trigger name
    const { triggerName } = await inquirer.prompt([
      {
        type: "input",
        name: "triggerName",
        message: "🔹 Enter the name of your new Apex Trigger:",
        validate: (input) => (input ? true : "❌ Trigger name cannot be empty.")
      }
    ]);

    // Step 2: Ask for sObject choice
    const { sobjectChoice } = await inquirer.prompt([
      {
        type: "list",
        name: "sobjectChoice",
        message: "🔹 Select the sObject for this trigger:",
        choices: [
          "Account",
          "Contact",
          "Opportunity",
          "Case",
          "Lead",
          "🔹 Not in the list (Enter manually)"
        ]
      }
    ]);

    let sobjectName = sobjectChoice;

    // Step 3: If "Not in the list" → ask for custom object name
    if (sobjectChoice === "🔹 Not in the list (Enter manually)") {
      const { customObject } = await inquirer.prompt([
        {
          type: "input",
          name: "customObject",
          message:
            "✍️  Enter the API name of your custom object (e.g., MyObject__c):",
          validate: (input) =>
            input ? true : "❌ Object API name cannot be empty."
        }
      ]);
      sobjectName = customObject;
    }

    // Final command
    const outputDir = "force-app/main/default/triggers";
    const command = `sf generate apex trigger --name ${triggerName} --sobject ${sobjectName} --output-dir ${outputDir}`;

    console.log(
      `🚀 Generating Apex trigger: ${triggerName} on ${sobjectName}...`
    );
    execSync(command, { stdio: "inherit" });

    const triggerFile = path.join(outputDir, `${triggerName}.trigger`);
    const metaFile = path.join(outputDir, `${triggerName}.trigger-meta.xml`);

    console.log("\n✅ Apex trigger created successfully!");
    console.log(`   - ${triggerFile}`);
    console.log(`   - ${metaFile}`);
  } catch (err) {
    console.error("❌ Failed to generate Apex trigger:", err.message);
  }
}

createTrigger();
