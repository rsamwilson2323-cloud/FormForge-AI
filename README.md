# FormForge AI — AI-Powered Google Forms Generator

An intelligent, AI-powered Google Forms generator that transforms natural-language prompts into complete, structured Google Forms automatically. Built using **n8n, Groq LLMs, and the Google Forms API**, FormForge AI understands form requirements, generates relevant questions, selects appropriate question types, and creates ready-to-use Google Forms.

---

## Table of Contents

- [Overview](#overview)
- [Key Features](#key-features)
- [Workflow Architecture](#workflow-architecture)
- [Tech Stack](#tech-stack)
- [How It Works](#how-it-works)
- [Supported Question Types](#supported-question-types)
- [AI Integration](#ai-integration)
- [Google Forms API Integration](#google-forms-api-integration)
- [Error Handling](#error-handling)
- [Project Structure](#project-structure)
- [Prerequisites](#prerequisites)
- [Installation & Setup](#installation--setup)
- [Google OAuth Configuration](#google-oauth-configuration)
- [Running the Project](#running-the-project)
- [Example Prompts](#example-prompts)
- [Security & Credentials](#security--credentials)
- [Future Enhancements](#future-enhancements)
- [License](#license)
- [Author](#author)

---

## Overview

FormForge AI eliminates the repetitive process of manually designing Google Forms.

Instead of creating every question, selecting answer types, configuring options, and organizing form sections manually, users simply describe what they need in natural language.

The AI analyzes the request and automatically generates a structured form containing:

- Appropriate form title
- Respondent-facing description
- Contextually relevant questions
- Intelligent question-type selection
- Required and optional question configuration
- Answer choices for selection-based questions

The generated structure is then converted into Google Forms API requests, creating a functional Google Form directly in the user's Google account.

## Key Features

- **Natural Language Processing:** Describe your form requirements using ordinary conversational language.
- **AI-Powered Question Generation:** Automatically generates relevant and meaningful questions.
- **Intelligent Question Classification:** Selects suitable question types based on the context of each question.
- **Automatic Form Creation:** Creates Google Forms through the official Google Forms API.
- **Dynamic Answer Options:** Generates appropriate options for multiple-choice, dropdown, and checkbox questions.
- **Required Field Detection:** Automatically determines which questions should be mandatory.
- **Structured AI Output:** Uses a structured output parser to maintain consistent form generation.
- **Automated Error Handling:** Detects API failures and returns useful troubleshooting information.
- **Instant Form Links:** Returns both respondent and editor URLs after successful creation.

---

## Workflow Architecture

<div align="center">

<img src="FormForge.png" alt="FormForge AI Workflow Architecture" width="100%">

**FormForge AI — n8n Automation Workflow**

</div>

### Workflow Components

| Component | Technology | Responsibility |
|---|---|---|
| User Prompt | n8n Chat Trigger | Receives natural-language form requirements |
| FormForge AI Agent | LangChain Agent | Understands requirements and generates form structure |
| OpenAI Chat Model | Groq-compatible LLM integration | Provides language-model reasoning for the agent |
| Form Structure Parser | Structured Output Parser | Validates and structures the generated response |
| Groq Chat Model | Groq LLM | Supports structured output generation |
| Build Form Payload | JavaScript | Converts AI output into Google Forms API requests |
| Create Google Form | HTTP Request | Creates a new Google Form |
| Add Form Questions | HTTP Request | Adds questions and form description |
| Format Success Response | JavaScript | Returns form details and links |
| Format Error Response | JavaScript | Generates troubleshooting information |

### Workflow Execution

The workflow follows this execution sequence:

```text
       USER PROMPT
            |
            v
     FORMF​​ORGE AI AGENT
            |
       +----+----+
       |         |
       v         v
   CHAT MODEL  OUTPUT PARSER
       |         |
       +----+----+
            |
            v
    BUILD FORM PAYLOAD
            |
            v
    CREATE GOOGLE FORM
            |
       +----+----+
       |         |
    SUCCESS     ERROR
       |         |
       v         v
   ADD FORM    FORMAT ERROR
   QUESTIONS   RESPONSE
       |
   +---+---+
   |       |
SUCCESS   ERROR
   |       |
   v       v
 FORMAT   FORMAT
 SUCCESS  ERROR
 RESPONSE RESPONSE
```

---

## Tech Stack

### Workflow Automation
- **n8n** — Workflow orchestration and automation.
- **LangChain** — AI agent and language-model integration.
- **n8n Chat Trigger** — Natural-language user input.

### Artificial Intelligence
- **Groq** — LLM inference and model integration.
- **Llama 3.3 70B Versatile** — Language model configured for the AI agent.
- **GPT-OSS 120B** — Model configured for structured output generation.
- **Structured Output Parser** — Schema-based response generation.

### Backend & Processing
- **JavaScript** — AI response processing and request construction.
- **Node.js** — Runtime environment for n8n.
- **HTTP Requests** — Communication with Google Forms API.

### API & Authentication
- **Google Forms API** — Automated Google Form creation.
- **Google OAuth 2.0** — Secure Google account authorization.

---

## How It Works

### 1. User Input

The user enters a natural-language request describing the form they want to create.

Example:

```text
Create a student registration form with name,
email, phone number, department, year of study,
and preferred events.
```

### 2. AI Requirement Analysis

The FormForge AI Agent analyzes the request and identifies:

- Form title
- Form description
- Question titles
- Appropriate question types
- Required field settings
- Answer options

### 3. Structured Output Generation

The AI generates a structured JSON response containing the complete form specification.

Example:

```json
{
  "title": "Student Registration Form",
  "description": "Please complete the registration form.",
  "questions": [
    {
      "title": "Full Name",
      "type": "TEXT",
      "required": true
    },
    {
      "title": "Email Address",
      "type": "EMAIL",
      "required": true
    },
    {
      "title": "Year of Study",
      "type": "MULTIPLE_CHOICE",
      "required": true,
      "options": [
        "1st Year",
        "2nd Year",
        "3rd Year",
        "4th Year"
      ]
    }
  ]
}
```

### 4. Payload Construction

The JavaScript processing node converts the generated structure into Google Forms API batch-update requests.

It handles:
- Question titles
- Question types
- Required settings
- Answer choices
- Form descriptions
- Question ordering

### 5. Google Form Creation

The workflow sends an HTTP POST request to:

```text
https://forms.googleapis.com/v1/forms
```

After creating the form, another API request adds the generated questions and description.

### 6. Result Generation

On successful execution, FormForge AI returns:

- Form title
- Number of questions
- Respondent URL
- Form editor URL
- Creation confirmation

The user can immediately share the respondent link or edit the generated form.

---

## Supported Question Types

FormForge AI supports eight question types in its AI-generated schema.

| Question Type | Description | Example |
|---|---|---|
| TEXT | Short text responses | Name, Roll Number |
| PARAGRAPH | Long text responses | Feedback, Comments |
| MULTIPLE_CHOICE | Single selection | Yes / No |
| DROPDOWN | Single selection from a list | Department |
| CHECKBOX | Multiple selections | Preferred Events |
| EMAIL | Email-address field in the AI schema | Email Address |
| DATE | Date selection | Date of Birth |
| TIME | Time selection | Preferred Time |

The workflow maps these question types to the corresponding Google Forms API question structures. Email is currently implemented as a short-text question rather than a separate validated email field.

---

## AI Integration

### FormForge AI Agent

The AI agent is responsible for understanding user requirements and generating complete form specifications.

Its instructions include:

- Context-aware question generation
- Automatic question-type selection
- Intelligent answer-option generation
- Required-field identification
- Form description generation
- Single-line question title enforcement

### Structured Output Parser

A manually defined JSON schema validates the generated form structure.

The schema requires:

- `title`
- `description`
- `questions`

Each question contains:
- `title`
- `type`
- `required`
- `options` (when applicable)

This ensures that the downstream JavaScript processing node receives a consistent data structure.

---

## Google Forms API Integration

FormForge AI uses the official Google Forms API for automated form creation.

### API Operations

| Operation | Method | Purpose |
|---|---|---|
| Create Form | POST | Creates a new Google Form |
| Batch Update | POST | Adds questions and updates form description |

### API Endpoints

**Create Form**

```text
POST https://forms.googleapis.com/v1/forms
```

**Add Questions**

```text
POST https://forms.googleapis.com/v1/forms/{formId}:batchUpdate
```

### Authentication

Google OAuth 2.0 is used to authorize API requests through the connected Google account.

Required OAuth scope:

```text
https://www.googleapis.com/auth/forms.body
```

---

## Error Handling

FormForge AI includes dedicated error-handling branches for API failures.

### Error Detection

The workflow checks for:
- Google Forms API errors
- Invalid API responses
- Form creation failures
- Question insertion failures

### Troubleshooting Guidance

When form creation fails, the workflow returns guidance covering:

1. Google OAuth2 credential configuration.
2. Google Forms API activation.
3. Required OAuth permissions.
4. Google account authorization.

The workflow also provides a successful response containing the generated form links when execution completes correctly.

---

## Project Structure

```text
FormForge-AI/
│
├── FormForge AI.json
│   └── Complete n8n workflow export
│
├── FormForge AI.mp4
│   └── Project demonstration video
│
├── FormForge.png
│   └── Workflow architecture screenshot
│
├── run.bat
│   └── Windows startup script for n8n
│
├── README.md
│   └── Project documentation
│
└── LICENSE
    └── Project license
```

---

## Prerequisites

Before running FormForge AI, ensure you have:

- Node.js and npm installed.
- n8n installed or accessible through npx.
- A Groq account and API credentials.
- A Google Cloud project.
- Google Forms API enabled.
- Google OAuth 2.0 credentials.

---

## Installation & Setup

### 1. Clone the Repository

```bash
git clone https://github.com/rsamwilson2323-cloud/FormForge-AI.git
```

### 2. Navigate to the Project

```bash
cd FormForge-AI
```

### 3. Start n8n

On Windows, execute:

```text
run.bat
```

Alternatively:

```bash
npx n8n
```

### 4. Open n8n

Navigate to:

```text
http://localhost:5678
```

### 5. Import the Workflow

1. Open the n8n dashboard.
2. Select Import from File.
3. Choose `FormForge AI.json`.
4. Import the workflow into your n8n workspace.

### 6. Configure AI Credentials

Configure the appropriate provider credentials for the chat model nodes.

### 7. Configure Google Credentials

Connect your Google OAuth2 account to both Google Forms HTTP Request nodes.

### 8. Activate and Test

Save the workflow, configure the chat trigger as required, and test it with a natural-language form request.

---

## Google OAuth Configuration

To enable automated Google Form creation:

1. Open Google Cloud Console.
2. Create or select a Google Cloud project.
3. Enable the Google Forms API.
4. Configure the OAuth consent screen.
5. Create OAuth 2.0 credentials.
6. Configure the Google OAuth2 credential in n8n.
7. Authorize the required Forms API scope.

```text
https://www.googleapis.com/auth/forms.body
```

**Note:** The workflow export does not contain usable personal credentials. Configure your own API keys and OAuth connections after importing.

---

## Running the Project

### Windows

Double-click:

```text
run.bat
```

The script launches n8n and opens the local workflow dashboard.

Keep the terminal window open while using n8n.

### Access Dashboard

```text
http://localhost:5678
```

Import the workflow if it has not already been imported.

---

## Example Prompts

Here are some example requests you can try:

**Student Registration**

```text
Create a student registration form with
name, email, phone, department and year of study.
```

**Event Registration**

```text
Create an event registration form with
participant details and checkbox options for
technical events, workshops and cultural events.
```

**Customer Feedback**

```text
Create a customer feedback form with
name, email, rating, service experience
and suggestions.
```

**Workshop Feedback**

```text
Create a workshop feedback form with
participant information, session ratings
and a paragraph question for suggestions.
```

---

## Security & Credentials

- API credentials must be configured within your own n8n instance.
- Google OAuth authorization is required for form creation.
- Never publish API keys, OAuth client secrets or access tokens.
- Use your own provider accounts and credentials.
- Review workflow permissions before exposing the n8n instance publicly.

---

## Future Enhancements

Potential improvements for future versions:

- Multiple-section Google Forms generation.
- Image and file-upload question support.
- Advanced form customization.
- Custom themes and styling.
- AI-powered form editing.
- Form templates and reusable presets.
- Response analysis and AI-generated summaries.
- Multi-language form generation.

---

## License

This project is distributed under the license included in this repository. See [LICENSE](LICENSE) for details.

---

## Author

**Sam Wilson**

Computer Science Engineering  
Artificial Intelligence & Machine Learning

GitHub: [@rsamwilson2323-cloud](https://github.com/rsamwilson2323-cloud)

---

<div align="center">

**FORMFORGE AI**

*Describe it. Generate it. Share it.*

Built with AI, n8n and Google Forms API.

</div>
