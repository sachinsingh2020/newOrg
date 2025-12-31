import readline from "readline";
import { execSync } from "child_process";
import path from "path";

const rl = readline.createInterface({
  input: process.stdin,
  output: process.stdout
});

rl.question("🔹 Enter the name of your new Apex Class: ", function (className) {
  if (!className) {
    console.error("❌ Class name cannot be empty.");
    rl.close();
    process.exit(1);
  }

  const outputDir = "force-app/main/default/classes";
  const command = `sf generate apex class --name ${className} --output-dir ${outputDir}`;

  try {
    console.log(`🚀 Generating Apex class: ${className}...`);
    execSync(command, { stdio: "inherit" });

    const clsFile = path.join(outputDir, `${className}.cls`);
    const metaFile = path.join(outputDir, `${className}.cls-meta.xml`);

    console.log("\n✅ Apex class created successfully!");
    console.log(`   - ${clsFile}`);
    console.log(`   - ${metaFile}`);
  } catch (err) {
    console.error("❌ Failed to generate Apex class:", err.message);
  } finally {
    rl.close();
  }
});
