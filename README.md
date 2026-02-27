# LWCAbhi

A Salesforce DX project featuring Lightning Web Components, Apex, Custom Objects, and Flows.

## Project Structure

```
force-app/main/default/
├── lwc/
│   └── helloWorld/          # Sample LWC component
├── classes/
│   ├── HelloWorldController.cls       # Apex controller with @AuraEnabled methods
│   └── HelloWorldControllerTest.cls   # Apex unit tests
├── objects/
│   └── Project__c/          # Custom object with Status, Description, DueDate fields
└── flows/
    └── NewProjectNotification.flow-meta.xml  # Record-triggered flow
```

## Prerequisites

- [Salesforce CLI](https://developer.salesforce.com/tools/salesforcecli)
- [VS Code](https://code.visualstudio.com/) with [Salesforce Extension Pack](https://marketplace.visualstudio.com/items?itemName=salesforce.salesforcedx-vscode)
- A Salesforce org (Developer Edition or Sandbox)

## Getting Started

### 1. Authorize your org

```bash
sf org login web --alias my-org
```

### 2. Push metadata to org

```bash
sf project deploy start --target-org my-org
```

### 3. Run Apex tests

```bash
sf apex run test --target-org my-org --test-level RunLocalTests --result-format human
```

### 4. Open the org

```bash
sf org open --target-org my-org
```

## Features

- **LWC Component** (`helloWorld`): Interactive greeting component deployable to App, Record, and Home pages
- **Apex Controller** (`HelloWorldController`): Server-side logic with `@AuraEnabled` methods for querying Accounts and generating greetings
- **Custom Object** (`Project__c`): Tracks projects with Name, Status (picklist), Description, and Due Date fields
- **Flow** (`NewProjectNotification`): Record-triggered flow that fires when a new Project is created with Status = "New"
