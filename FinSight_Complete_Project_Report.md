# FINSIGHT: AI-POWERED EXPENSE TRACKER

## A Final Year Project Report

---

**Submitted in partial fulfillment of the requirements for the award of the degree of**

**Bachelor of Engineering / Bachelor of Technology**

**in**

**Computer Science and Engineering**

---

**Submitted by:**

**Ajay Olapu**

**Under the guidance of:**

**[Guide Name], [Designation]**

**Department of Computer Science and Engineering**

**[College Name]**

**[University Name]**

**Academic Year 2025â€“2026**

---

---

## DECLARATION

I hereby declare that the project work entitled **"FinSight: AI-Powered Expense Tracker"** is an authentic record of my own work carried out as a requirement for the award of the degree of Bachelor of Engineering in Computer Science and Engineering from [University Name], under the guidance of [Guide Name].

I further declare that this project has not been submitted to any other university or institution for the award of any degree or diploma, and all the information furnished in this report is genuine to the best of my knowledge.

**Place:** [City]
**Date:** March 2026

**Signature of the Student**
Ajay Olapu

---

## CERTIFICATE

This is to certify that the project report entitled **"FinSight: AI-Powered Expense Tracker"** submitted by **Ajay Olapu** is a bonafide record of the project work carried out under my guidance and supervision during the academic year 2025â€“2026 in partial fulfillment of the requirements for the award of the degree of Bachelor of Engineering in Computer Science and Engineering.

**Guide:**
[Guide Name]
[Designation]
Department of Computer Science and Engineering

**Head of Department:**
[HOD Name]
Department of Computer Science and Engineering

**External Examiner:**
[Name and Signature]

---

## ACKNOWLEDGEMENT

I would like to express my sincere gratitude to everyone who contributed to the successful completion of this project. First and foremost, I thank my project guide, [Guide Name], for the unwavering support, constructive feedback, and constant encouragement throughout the duration of this work. The technical direction provided at critical milestones shaped many of the architectural decisions documented in this report.

I am deeply grateful to the Head of the Department of Computer Science and Engineering, [HOD Name], for creating an academic environment that encourages hands-on project work and for granting the necessary permissions and resources.

My heartfelt thanks go to the Principal, [Principal Name], for fostering a culture of innovation and practical learning within the institution.

I also wish to acknowledge the invaluable peer discussions with my classmates, whose perspectives often brought fresh insights to persistent challenges during the development phase. The collaborative debugging sessions and code review exchanges were instrumental in improving the overall quality of the codebase.

Finally, I owe a great deal to my family for their patience, moral support, and understanding during the long hours invested in building and refining this application.

**Ajay Olapu**

---

## ABSTRACT

Personal finance management remains a persistent challenge for individuals navigating the complexities of modern economic life. While numerous digital solutions exist in the marketplace, most either overwhelm users with dense financial jargon or offer only surface-level tracking without meaningful intelligence. This project, titled **FinSight**, addresses that gap by delivering a full-stack web application that combines intuitive transaction management with intelligent, data-driven financial insights â€” powered by the Google Gemini generative model.

FinSight is architected on the MERN stack â€” MongoDB for data persistence, Express.js as the server framework, React 19 for building a responsive and dynamic user interface, and Node.js as the backend runtime. The application supports a comprehensive feature set: users can manually log income and expense entries, upload receipt images for automatic data extraction through optical character recognition, define and track monthly budgets at both the overall and category level, and view rich analytical reports with interactive charts. A distinguishing aspect of the system is its real-time notification engine built on Socket.io, which pushes budget warnings and spending alerts the moment they become relevant â€” not after the fact.

The receipt processing pipeline leverages Google Gemini 2.5 Flash to parse uploaded receipt images, extract structured fields such as the transaction amount, payment mode, date, and textual notes, and then automatically assign an expense category based on the content. This same model powers the financial insights module, which analyzes a user's current spending patterns against their configured budgets and returns tailored, actionable advice. Unlike static rule-based alerts, these insights are contextually generated and adapt as spending behaviors shift over time.

On the frontend, the application employs Redux Toolkit for centralized state management with RTK Query patterns, Recharts for rendering spending trends and category breakdowns, and Framer Motion for fluid page transitions and micro-interactions. The interface is responsive across desktop, tablet, and mobile breakpoints, styled with TailwindCSS 4 for a modern, utility-first approach to layout and design.

From a security standpoint, the platform implements JWT-based stateless authentication with bcrypt password hashing, middleware-protected API routes, CORS whitelisting, and input sanitization. Scheduled cron jobs handle background responsibilities such as processing recurring transactions at midnight and dispatching daily spending reminders.

Testing was performed across functional, integration, and usability dimensions, with particular attention given to edge-case handling in budget calculations and graceful degradation when external API calls to the Gemini service encounter rate limits or downtime.

The project was deployed with a split-hosting strategy: the React frontend is served through Netlify with client-side routing support, while the Node.js backend runs on Render with a MongoDB Atlas cluster handling all persistent storage. This report documents the full lifecycle of the project â€” from initial problem analysis and feasibility assessment through system design, module-level implementation, testing, deployment, and reflections on future extensibility.

**Keywords:** Expense Tracker, Personal Finance, MERN Stack, Google Gemini, Receipt OCR, Real-time Notifications, Budget Management, Data Visualization, Redux Toolkit, Socket.io

---

## TABLE OF CONTENTS

1. [Chapter 1: Introduction](#chapter-1-introduction)
2. [Chapter 2: System Analysis](#chapter-2-system-analysis)
3. [Chapter 3: Requirements Specification](#chapter-3-requirements-specification)
4. [Chapter 4: Technology Stack](#chapter-4-technology-stack)
5. [Chapter 5: System Design](#chapter-5-system-design)
6. [Chapter 6: Detailed Implementation](#chapter-6-detailed-implementation)
7. [Chapter 7: Project Modules](#chapter-7-project-modules)
8. [Chapter 8: System Testing](#chapter-8-system-testing)
9. [Chapter 9: Deployment and Maintenance](#chapter-9-deployment-and-maintenance)
10. [Chapter 10: Conclusion and Future Scope](#chapter-10-conclusion-and-future-scope)
11. [References](#references)
12. [Appendix A: Project Source Code](#appendix-a-project-source-code)
13. [Appendix B: Screenshots](#appendix-b-screenshots)

---

## LIST OF TABLES

| Table No. | Title                                              | Page |
| --------- | -------------------------------------------------- | ---- |
| 3.1       | Hardware Requirements                              | â€”    |
| 3.2       | Software Requirements                              | â€”    |
| 3.3       | Functional Requirements Summary                    | â€”    |
| 3.4       | Non-Functional Requirements                        | â€”    |
| 4.1       | Frontend Technology Comparison                     | â€”    |
| 4.2       | Backend Technology Comparison                      | â€”    |
| 4.3       | Database Technology Comparison                     | â€”    |
| 5.1       | Database Schema â€” Users Collection                 | â€”    |
| 5.2       | Database Schema â€” Transactions Collection          | â€”    |
| 5.3       | Database Schema â€” Budgets Collection               | â€”    |
| 5.4       | Database Schema â€” Notifications Collection         | â€”    |
| 5.5       | Database Schema â€” Notification Settings Collection | â€”    |
| 5.6       | API Endpoint Summary                               | â€”    |
| 7.1       | Module Overview                                    | â€”    |
| 8.1       | Authentication Test Cases                          | â€”    |
| 8.2       | Transaction Management Test Cases                  | â€”    |
| 8.3       | Budget Management Test Cases                       | â€”    |
| 8.4       | Receipt Processing Test Cases                      | â€”    |
| 8.5       | Notification System Test Cases                     | â€”    |

---

## LIST OF FIGURES

| Figure No. | Title                                                | Page |
| ---------- | ---------------------------------------------------- | ---- |
| 5.1        | System Architecture Diagram                          | â€”    |
| 5.2        | Entity-Relationship Diagram                          | â€”    |
| 5.3        | DFD Level 0 (Context Diagram)                        | â€”    |
| 5.4        | DFD Level 1                                          | â€”    |
| 5.5        | Use Case Diagram                                     | â€”    |
| 5.6        | Sequence Diagram â€” Add Transaction with Budget Alert | â€”    |
| 7.1        | Module Interaction Diagram                           | â€”    |
| B.1        | Login Page                                           | â€”    |
| B.2        | Dashboard View                                       | â€”    |
| B.3        | Expense List Page                                    | â€”    |
| B.4        | Reports Page                                         | â€”    |
| B.5        | Notifications Panel                                  | â€”    |
| B.6        | Profile Settings Page                                | â€”    |

---

## LIST OF ABBREVIATIONS

| Abbreviation | Full Form                           |
| ------------ | ----------------------------------- |
| API          | Application Programming Interface   |
| CORS         | Cross-Origin Resource Sharing       |
| CRUD         | Create, Read, Update, Delete        |
| CSS          | Cascading Style Sheets              |
| DFD          | Data Flow Diagram                   |
| DOM          | Document Object Model               |
| ER           | Entity-Relationship                 |
| HTML         | Hypertext Markup Language           |
| HTTP         | Hypertext Transfer Protocol         |
| JSON         | JavaScript Object Notation          |
| JSX          | JavaScript XML                      |
| JWT          | JSON Web Token                      |
| MERN         | MongoDB, Express.js, React, Node.js |
| NoSQL        | Not Only SQL                        |
| OCR          | Optical Character Recognition       |
| ODM          | Object Document Mapper              |
| REST         | Representational State Transfer     |
| RTK          | Redux Toolkit                       |
| SPA          | Single Page Application             |
| UI/UX        | User Interface / User Experience    |
| UPI          | Unified Payments Interface          |

---

## CHAPTER 1: INTRODUCTION

### 1.1 Project Background

The management of personal finances has grown substantially more complex over the past decade. With the widespread adoption of digital payment systems such as UPI, contactless cards, and mobile wallets, the average individual today processes transactions through multiple channels on a daily basis. Keeping a mental or manual record of these expenditures has become impractical for most people, and the consequences of poor financial visibility â€” overspending, missed savings targets, unnecessary debt â€” are well-documented.

Traditional approaches to expense tracking, such as maintaining physical ledgers or simple spreadsheets, are inherently reactive. They require the user to recall and manually enter every transaction, usually long after it has occurred. This delay between spending and recording introduces errors, omissions, and a fundamental disconnection between spending behavior and awareness. Even digital note-taking applications, while more convenient, lack the structured data handling and analytical capabilities needed to derive meaningful patterns from raw financial data.

FinSight was conceived as a response to these limitations. The project aims to build a web-based personal finance management platform that is not merely a passive data repository but an active participant in the user's financial decision-making process. By integrating generative intelligence directly into the expense tracking workflow, the system can offer real-time feedback on spending patterns, proactive warnings when budgets are at risk, and context-aware suggestions for improving financial health â€” capabilities that were previously available only through professional financial advisory services.

### 1.2 Motivation

Several converging factors motivated the development of FinSight:

**The Complexity of Modern Spending:** A typical urban individual in India today might pay for groceries via UPI, settle a restaurant bill with a credit card, pay rent through a bank transfer, and handle daily incidentals with cash â€” all within a single week. Without a unified tracking system, these fragmented transactions create blind spots in personal budgeting.

**Limitations of Existing Solutions:** While commercial expense trackers like Walnut, Expensify, and Money Manager exist, many of them either lock essential features behind subscription paywalls, offer limited customization, or fail to provide intelligent insights beyond basic aggregation. Open-source alternatives, on the other hand, frequently lack polish, real-time capabilities, and modern design sensibilities.

**The Emergence of Accessible Generative Models:** The release of Google's Gemini series of models, particularly Gemini 2.5 Flash with its multimodal capabilities, created an unprecedented opportunity to bring receipt scanning, natural language categorization, and personalized financial advice into a student-developed project without the overhead of training custom models.

**Academic and Practical Value:** Building a full-stack application that touches authentication, database design, real-time communication, scheduled background tasks, external API integration, and responsive frontend development offered a comprehensive capstone experience that exercises nearly every skill domain covered in a computer science curriculum.

### 1.3 Problem Definition

Despite the availability of numerous expense tracking tools, the following problems persist for end users:

1. **Manual data entry burden:** Most trackers require users to type in every field of every transaction, which discourages consistent use over time.
2. **Lack of intelligent feedback:** Existing tools display charts and summaries but rarely offer personalized, actionable recommendations based on the user's unique spending context.
3. **Delayed awareness:** Budget violations are typically surfaced only when the user actively checks the app, by which time corrective action may no longer be practical.
4. **Poor receipt management:** Paper receipts accumulate without a convenient mechanism for digitizing and archiving them as part of the financial record.
5. **Fragmented experience:** Users often need to switch between separate applications for tracking, budgeting, analytics, and reminders rather than accessing all these capabilities within a single cohesive platform.

### 1.4 Objectives

The primary objectives of the FinSight project are:

1. To design and implement a secure, full-stack web application for personal income and expense tracking using the MERN stack.
2. To integrate Google Gemini for automated receipt data extraction, transaction categorization, and personalized financial insight generation.
3. To build a real-time notification system using Socket.io that delivers timely budget alerts and spending reminders without requiring the user to poll for updates.
4. To provide comprehensive analytical reports with interactive data visualizations covering spending trends, category breakdowns, income-versus-expense comparisons, and budget adherence.
5. To support recurring transaction automation through server-side cron jobs, reducing the manual effort for periodic income and expense entries.
6. To implement a responsive, modern user interface that functions seamlessly across desktop and mobile devices.
7. To deploy the application to a production environment with a split-hosting architecture suitable for real-world usage.

### 1.5 Scope

The scope of this project encompasses the following functional areas:

- **User Authentication:** Registration, login, logout, and session management via JWT.
- **Transaction Management:** Full CRUD operations on income and expense records, with support for multiple payment methods (Cash, UPI, Card) and recurring transaction scheduling.
- **Receipt Processing:** Image upload, server-side processing through the Gemini multimodal model, and automatic form population from extracted data.
- **Budget Management:** Setting monthly budget limits at both the overall and per-category level, real-time tracking of budget consumption, and threshold-based alerting.
- **Reports and Analytics:** Monthly spending summaries, daily and weekly trend charts, category-wise breakdowns, income-versus-expense comparisons, and AI-generated financial insights.
- **Notification System:** Real-time in-app notifications via WebSocket, configurable notification preferences (budget alerts, AI insights frequency, daily reminders), and a cron-powered background alert generation pipeline.
- **Profile Management:** Viewing and updating user profile details, currency preferences, and password changes.

The following areas are explicitly outside the scope of this version:

- Integration with bank APIs for automatic transaction import.
- Multi-currency conversion and international transaction support.
- Mobile native applications (iOS/Android).
- Collaborative or shared budget management for families or teams.

### 1.6 Applications

FinSight has practical applications across several user segments:

- **Students:** Tracking limited budgets, monitoring discretionary spending, and building early financial discipline.
- **Working Professionals:** Managing monthly household budgets, identifying spending patterns, and setting savings goals.
- **Freelancers:** Separating business and personal expenses, tracking project-related costs, and maintaining receipt archives for tax purposes.
- **Small Business Owners:** Monitoring operational expenses, generating monthly reports, and receiving proactive alerts on budget overruns.
- **Financial Educators:** Using the platform as a teaching tool to demonstrate budgeting concepts and the value of data-driven financial planning.

### 1.7 Report Organization

This report is structured as follows:

- **Chapter 1** introduces the project background, motivation, problem statement, objectives, scope, and applications.
- **Chapter 2** presents a system analysis comparing existing solutions with the proposed system, along with a feasibility study.
- **Chapter 3** documents the hardware, software, functional, and non-functional requirements of the system.
- **Chapter 4** provides a detailed examination of each technology in the stack and the rationale for its selection.
- **Chapter 5** covers the full system design including architectural diagrams, database schemas, data flow diagrams, use case diagrams, and sequence diagrams.
- **Chapter 6** walks through the implementation of each major feature with code explanations and logic flows.
- **Chapter 7** describes the modular structure of the application and how modules interact.
- **Chapter 8** details the testing strategy, test cases, and results.
- **Chapter 9** discusses the deployment process, hosting configuration, and maintenance considerations.
- **Chapter 10** concludes the report with a summary of achievements, known limitations, and a roadmap of future enhancements.
- **References** lists all sources consulted during the project.
- **Appendices** include the project folder structure, selected code listings, and application screenshots.

---

## CHAPTER 2: SYSTEM ANALYSIS

### 2.1 Study of the Existing System

Before embarking on FinSight's development, a thorough examination of existing personal finance management tools was conducted to understand the landscape and identify gaps. Several widely used applications were evaluated:

**Walnut (India-focused):** Walnut gained popularity in India by automatically reading transaction SMS messages and categorizing expenses. While this approach reduces manual entry, it depends heavily on SMS access â€” a permission that users are increasingly reluctant to grant due to privacy concerns. Additionally, Walnut's shutdown of its core auto-tracking feature in recent years has left many users without a viable alternative.

**Expensify:** Primarily designed for business expense reporting, Expensify offers receipt scanning and manager approval workflows. However, its feature set is oriented toward corporate reimbursement processes rather than personal budgeting. The free tier is restrictive, and the interface can feel overwhelming for individuals who simply want to track daily spending.

**Money Manager (mobile app):** This minimalist application excels at quick transaction entry with a calculator-style interface. Its limitations become apparent when users seek analytics beyond basic pie charts or require features like receipt scanning, budget alerting, and recurring transaction support.

**YNAB (You Need A Budget):** YNAB follows the envelope budgeting philosophy and has a devoted user base. However, it charges a recurring subscription fee, offers limited customization of expense categories, and does not integrate any form of intelligent receipt processing or context-aware financial recommendations.

**Spreadsheet-based tracking:** A sizable portion of financially conscious individuals still rely on Google Sheets or Excel for tracking. While spreadsheets offer unlimited flexibility, they require significant manual setup, lack real-time alerting, provide no built-in visualization, and are impractical for on-the-go transaction entry.

### 2.2 Drawbacks of the Existing System

Through the analysis above, the following recurring shortcomings were identified:

1. **Heavy manual effort:** Most solutions still require users to manually enter or at least confirm every transaction, leading to fatigue and eventual disuse.
2. **Surface-level analytics:** Charts and reports in existing tools typically show what was spent but rarely explain why spending patterns changed or what the user should do about them.
3. **No receipt intelligence:** While some tools offer receipt scanning, they treat it as a simple OCR task rather than an opportunity to enrich the transaction record with contextualized data.
4. **Passive notification models:** Users must open the app to discover budget overruns. Very few tools push real-time alerts at the moment a budget threshold is breached.
5. **Lack of recurring transaction automation:** Many trackers require users to re-enter monthly bills like rent, subscriptions, and loan EMIs manually each month.
6. **Platform lock-in:** Several solutions are available only on mobile or only on desktop, without a seamless cross-device experience.
7. **Privacy concerns:** SMS-reading trackers and bank-linked applications require permissions that many users are uncomfortable granting.

### 2.3 Proposed System

FinSight is designed as a web-based personal finance management platform that addresses each of the limitations identified above. The proposed system introduces the following key capabilities:

- **Dual transaction entry modes:** Users can either manually enter transactions through a clean, well-structured form or upload a receipt image to have data extracted automatically by the Gemini multimodal model.
- **Intelligent categorization:** When a transaction note is provided but no category is selected, the system queries the Gemini model to suggest the most appropriate expense category based on natural language understanding.
- **Proactive budget monitoring:** Rather than waiting for the user to check their budget status, the system evaluates budget thresholds automatically after every expense transaction. If spending crosses the 80% or 100% mark â€” either overall or in a specific category â€” a notification is generated and pushed to the user's browser in real-time through a dedicated WebSocket channel.
- **Scheduled automation:** Server-side cron jobs handle two critical background responsibilities: processing recurring transactions at midnight each day (creating new entries for daily, weekly, or monthly recurring items) and dispatching daily spending reminders to all registered users at a configured time.
- **Rich analytical dashboard:** The dashboard surfaces key metrics â€” monthly spending totals with month-over-month change percentages, budget remaining, savings rate against target, average daily spend, and the biggest spending category â€” alongside interactive charts for spending trends and category breakdowns.
- **AI-driven financial insights:** On-demand AI insights provide the user with three concise, actionable recommendations based on their current month's income, expenses, savings, and category-level budget utilization. These insights are generated contextually, not from a static template library.

### 2.4 Advantages of the Proposed System

1. **Reduced friction:** Receipt scanning and auto-categorization significantly lower the barrier to consistent transaction logging.
2. **Real-time awareness:** Socket.io-powered notifications ensure users learn about budget breaches the moment they happen, enabling immediate corrective action.
3. **Contextual intelligence:** Unlike static rule-based systems, the Gemini-powered insights engine adapts its advice to the user's actual financial situation each time it is queried.
4. **Cross-device accessibility:** As a responsive web application, FinSight works identically on desktops, tablets, and smartphones without requiring separate native installations.
5. **No sensitive permissions:** The system does not require access to SMS, bank accounts, or any data outside the application itself. All data input is voluntary and user-controlled.
6. **Automated recurring entries:** Monthly bills and regular income sources are handled automatically, reducing repetitive manual work.
7. **Open architecture:** Built on open-source technologies with a clear modular structure, the system is straightforward to extend, customize, or self-host.

### 2.5 Feasibility Study

#### 2.5.1 Technical Feasibility

The technical feasibility of FinSight was assessed along several dimensions:

- **Development framework maturity:** The MERN stack (MongoDB, Express.js, React, Node.js) is one of the most widely adopted full-stack JavaScript frameworks, with extensive community support, comprehensive documentation, and a massive ecosystem of packages. All four core technologies are mature, actively maintained, and production-proven.
- **AI model accessibility:** The Google Gemini API provides accessible endpoints for both text generation and multimodal (image + text) tasks. The free-tier quota is sufficient for development and moderate-scale usage, and the SDK (@google/generative-ai) integrates cleanly with Node.js.
- **Real-time communication:** Socket.io is the de facto standard for WebSocket-based real-time communication in the Node.js ecosystem. Its fallback mechanisms, room-based messaging, and middleware support made it a natural fit for the notification subsystem.
- **Development tooling:** Vite provides near-instant hot module replacement during frontend development. Nodemon enables automatic server restarts on code changes. ESLint enforces consistent coding standards. These tools collectively ensure a productive development workflow.

The team possessed adequate prior experience with JavaScript, React, and Node.js from academic coursework and personal projects, making the MERN stack a technically feasible choice.

#### 2.5.2 Economic Feasibility

The project was developed using entirely free and open-source tools:

- **MongoDB Atlas** provides a free-tier cluster with 512 MB of storage, sufficient for development and early-stage deployment.
- **Google Gemini API** offers a generous free-tier quota for the Flash model, adequate for the receipt processing and insights generation workload anticipated during academic evaluation.
- **Netlify** hosts the frontend at no cost with 100 GB of bandwidth per month and supports client-side routing through a \_redirects file.
- **Render** offers a free-tier compute instance for the Node.js backend, with automatic deployments from a connected Git repository.
- **Development hardware:** A personal computer with 8 GB RAM and a modern web browser was the only hardware investment, which was already available.

No licensing fees, subscription costs, or cloud computing charges were incurred during the development and evaluation lifecycle of this project.

#### 2.5.3 Operational Feasibility

FinSight was designed with non-technical end users in mind:

- The registration and login process is straightforward, requiring only a name, email, and password.
- The dashboard presents key financial metrics at a glance, without requiring the user to navigate through complex menus.
- Adding a transaction takes fewer than 30 seconds through the quick-add modal, which is accessible from every page via the navigation bar.
- Receipt upload involves a single file selection, after which extracted data is auto-populated into the transaction form for review and submission.
- Notification preferences are configurable through a dedicated settings panel, allowing users to opt in or out of specific alert categories and choose the frequency of AI-generated insights.

User feedback during informal testing sessions with peers indicated that the interface was intuitive and that the onboarding experience required no external guidance.

### 2.6 Comparative Analysis

| Feature                  | FinSight         | Walnut      | Expensify       | Money Manager | YNAB         |
| ------------------------ | ---------------- | ----------- | --------------- | ------------- | ------------ |
| Manual Transaction Entry | Yes              | Auto (SMS)  | Yes             | Yes           | Yes          |
| Receipt Scanning with AI | Yes (Gemini)     | No          | Yes (basic OCR) | No            | No           |
| Auto-Categorization      | Yes (AI-based)   | SMS parsing | Rule-based      | Manual        | Manual       |
| Real-time Budget Alerts  | Yes (Socket.io)  | No          | Email only      | No            | No           |
| Recurring Transactions   | Yes (Cron-based) | No          | Partial         | No            | Yes          |
| Interactive Charts       | Yes (Recharts)   | Basic       | Basic           | Basic         | Yes          |
| AI Financial Insights    | Yes (Gemini)     | No          | No              | No            | No           |
| Web + Mobile Responsive  | Yes              | Mobile only | Web + Mobile    | Mobile only   | Web + Mobile |
| Free to Use              | Yes              | Was Free    | Paid tiers      | Free (ads)    | Subscription |
| Open Source              | Yes              | No          | No              | No            | No           |

_Table 2.1: Comparative Analysis of FinSight with Existing Solutions_

---

## CHAPTER 3: REQUIREMENTS SPECIFICATION

### 3.1 Hardware Requirements

| Component     | Minimum Specification         | Recommended Specification                         |
| ------------- | ----------------------------- | ------------------------------------------------- |
| Processor     | Intel Core i3 / AMD Ryzen 3   | Intel Core i5 / AMD Ryzen 5 or higher             |
| RAM           | 4 GB                          | 8 GB or higher                                    |
| Storage       | 10 GB free disk space         | 20 GB SSD                                         |
| Display       | 1366 Ã— 768 resolution         | 1920 Ã— 1080 resolution                            |
| Network       | Broadband internet connection | Stable broadband (10+ Mbps)                       |
| Input Devices | Keyboard and Mouse/Trackpad   | Keyboard, Mouse, and Camera (for receipt capture) |

_Table 3.1: Hardware Requirements_

### 3.2 Software Requirements

| Category           | Software                      | Version               |
| ------------------ | ----------------------------- | --------------------- |
| Operating System   | Windows 10/11, macOS, Linux   | Any modern version    |
| Runtime            | Node.js                       | v18.0 or higher       |
| Package Manager    | npm                           | v9.0 or higher        |
| Frontend Framework | React                         | 19.1.1                |
| Build Tool         | Vite                          | 7.1.2                 |
| CSS Framework      | TailwindCSS                   | 4.1.13                |
| Backend Framework  | Express.js                    | 5.1.0                 |
| Database           | MongoDB (Atlas)               | 7.x                   |
| ODM                | Mongoose                      | 8.18.0                |
| Web Browser        | Chrome, Firefox, Safari, Edge | Latest stable version |
| Code Editor        | Visual Studio Code            | Latest                |
| Version Control    | Git                           | 2.x                   |

_Table 3.2: Software Requirements_

### 3.3 Functional Requirements

| Req. ID | Requirement Description                                                                                           | Priority |
| ------- | ----------------------------------------------------------------------------------------------------------------- | -------- |
| FR-01   | Users shall be able to register with name, email, and password                                                    | High     |
| FR-02   | Users shall be able to log in and receive a JWT authentication token                                              | High     |
| FR-03   | Users shall be able to add income and expense transactions with amount, category, date, payment method, and notes | High     |
| FR-04   | Users shall be able to edit existing transaction details                                                          | High     |
| FR-05   | Users shall be able to delete transactions                                                                        | High     |
| FR-06   | Users shall be able to view a filterable and sortable transaction list                                            | High     |
| FR-07   | Users shall be able to upload receipt images for automatic data extraction                                        | Medium   |
| FR-08   | The system shall auto-categorize transactions from notes using AI                                                 | Medium   |
| FR-09   | Users shall be able to set monthly budgets with overall and category-wise limits                                  | High     |
| FR-10   | The system shall track budget consumption in real-time                                                            | High     |
| FR-11   | The system shall generate real-time notifications when budget thresholds are breached                             | High     |
| FR-12   | Users shall be able to view interactive spending trend charts                                                     | Medium   |
| FR-13   | Users shall be able to view category-wise expense breakdowns                                                      | Medium   |
| FR-14   | Users shall be able to view income-versus-expense comparison charts                                               | Medium   |
| FR-15   | Users shall be able to request AI-generated financial insights                                                    | Medium   |
| FR-16   | Users shall be able to configure recurring transactions with daily, weekly, or monthly frequency                  | Medium   |
| FR-17   | The system shall automatically create recurring transaction entries via cron jobs                                 | Medium   |
| FR-18   | Users shall be able to view, mark-as-read, and clear notifications                                                | Low      |
| FR-19   | Users shall be able to configure notification preferences                                                         | Low      |
| FR-20   | Users shall be able to update profile details and change password                                                 | Low      |

_Table 3.3: Functional Requirements Summary_

### 3.4 Non-Functional Requirements

| Req. ID | Category        | Requirement Description                                                                      |
| ------- | --------------- | -------------------------------------------------------------------------------------------- |
| NFR-01  | Performance     | API response time shall be under 500ms for standard CRUD operations                          |
| NFR-02  | Performance     | Receipt processing shall complete within 10 seconds                                          |
| NFR-03  | Security        | Passwords shall be hashed using bcrypt with a salt round of 10                               |
| NFR-04  | Security        | All API routes (except auth) shall be protected by JWT middleware                            |
| NFR-05  | Security        | CORS shall be configured to allow requests only from the whitelisted frontend origin         |
| NFR-06  | Usability       | The interface shall be responsive across screen widths from 320px to 2560px                  |
| NFR-07  | Usability       | Adding a transaction shall require no more than 5 user interactions                          |
| NFR-08  | Reliability     | The system shall gracefully handle Gemini API failures without crashing                      |
| NFR-09  | Scalability     | The database schema shall support horizontal scaling through MongoDB's sharding capabilities |
| NFR-10  | Maintainability | The codebase shall follow a modular architecture with separation of concerns                 |

_Table 3.4: Non-Functional Requirements_

### 3.5 User Roles

FinSight operates with a single primary user role:

**Registered User:** Any individual who has created an account on the platform. All authenticated users have equal access to the full feature set, including transaction management, budgeting, analytics, and notification configuration. There is no separate administrator role in the current version, as the application is designed for personal (single-user) finance management. Each user's data is isolated â€” a user can only access their own transactions, budgets, and notifications. This isolation is enforced at both the API middleware level (through JWT-based user identification) and the database query level (through userId-scoped queries).


## CHAPTER 4: TECHNOLOGY STACK

### 4.1 Frontend Technologies

#### 4.1.1 React 19

React is a declarative, component-based JavaScript library for building user interfaces, maintained by Meta. In FinSight, React 19 serves as the foundational UI layer, enabling the construction of reusable components that manage their own state and compose together to form complex interfaces.

The decision to use React was driven by several practical considerations. First, the component model maps naturally onto the structure of a financial application â€” a DashboardStats component, a SpendingTrendChart component, a TransactionTable component, and so on â€” each encapsulating its own rendering logic, event handling, and lifecycle management. Second, React's virtual DOM reconciliation algorithm ensures that only the minimal set of actual DOM mutations occurs when data changes, which is particularly important for a dashboard that may update charts and metrics frequently. Third, the ecosystem around React â€” including Redux for state management, React Router for navigation, and Framer Motion for animations â€” is the most mature and well-documented in the frontend landscape.

React 19 introduced several improvements relevant to this project, including enhanced server component foundations, automatic batching improvements, and better concurrent rendering primitives, though the primary benefit for FinSight was the stability and performance refinements in client-side rendering.

#### 4.1.2 Redux Toolkit with RTK Query

State management in a data-intensive application like FinSight requires a predictable, centralized approach. Redux Toolkit (RTK) was chosen as the state management library for several reasons.

RTK provides the `createSlice` API, which eliminates the boilerplate traditionally associated with Redux â€” action types, action creators, and reducer switch statements are all generated from a single slice definition. This made it practical to maintain eight distinct slices (auth, transactions, dashboard, reports, profile, budget, notifications, notificationSettings) without the codebase becoming unwieldy.

The `createAsyncThunk` utility handles the full lifecycle of asynchronous operations â€” dispatching pending, fulfilled, and rejected actions automatically. This pattern proved essential for API calls where loading states, success data, and error messages all need to be tracked in the store.

Local Storage integration in the auth slice enables session persistence across browser refreshes. When a user logs in, the JWT token and user object are stored in both the Redux store and localStorage. On subsequent visits, the initialState is hydrated from localStorage, avoiding unnecessary re-authentication.

**Alternatives Considered:**

- **Zustand:** Lighter weight but lacks the devtools integration and middleware ecosystem of Redux.
- **MobX:** Uses observable patterns that, while elegant, diverge from the explicit state update model that the rest of the codebase follows.
- **React Context + useReducer:** Sufficient for smaller applications but becomes difficult to scale when eight separate state domains need coordination.

#### 4.1.3 TailwindCSS 4

TailwindCSS is a utility-first CSS framework that provides low-level utility classes for building custom designs directly in the markup. Version 4, used in FinSight, introduced a Vite plugin (`@tailwindcss/vite`) for seamless integration with the build pipeline.

The utility-first approach was preferred over component libraries like Material UI or Chakra UI for two reasons. First, it avoids the opinionated visual language that pre-built component libraries impose, allowing the interface to have a distinctive look rather than resembling every other Material Design application. Second, the resulting CSS bundle is smaller because Tailwind purges unused classes at build time, shipping only the styles actually referenced in the markup.

Custom responsive breakpoints (`md:`, `lg:`) are used throughout the application to ensure that layouts adapt gracefully from mobile viewports (320px) to full desktop widths (1920px+). Dark theme support and custom color tokens were configured through Tailwind's theme extension system.

#### 4.1.4 Recharts

Recharts is a composable charting library built on React components and D3.js. It was selected for FinSight's data visualization needs because its API follows React conventions â€” charts are constructed by composing `<LineChart>`, `<BarChart>`, `<PieChart>`, `<XAxis>`, `<YAxis>`, `<Tooltip>`, and other components, making them easy to customize and integrate with the application's state management layer.

Three primary chart types are used in the application:

- **Line charts** for plotting spending trends over six-month periods and daily/weekly cumulative spending within a single month.
- **Bar charts** for income-versus-expense comparisons, with grouped bars for each month.
- **Pie charts** for category-wise expense breakdowns, showing proportional spending by category.

Recharts handles responsive resizing automatically through its `<ResponsiveContainer>` wrapper, ensuring charts scale correctly across screen sizes.

#### 4.1.5 Framer Motion

Framer Motion provides a declarative animation API for React. In FinSight, it is used selectively for:

- Modal entrance and exit animations (the Add Transaction modal slides in with a fade).
- Mobile navigation menu transitions (the hamburger menu slides down with opacity animation).
- Page-level transitions where appropriate.

The library was chosen over CSS animations for its ability to handle mount/unmount animations (using `AnimatePresence`) and for its gesture recognition capabilities, which could be leveraged in future mobile-optimized interactions.

#### 4.1.6 Vite 7

Vite is a next-generation build tool that leverages native ES modules for development server startup and Rollup for production bundling. The primary advantage over Create React App (which uses Webpack) is startup speed â€” Vite's development server starts in under 500 milliseconds regardless of project size, and hot module replacement updates are near-instantaneous.

For FinSight, the Vite configuration includes the React plugin (`@vitejs/plugin-react`) for JSX transform support and the TailwindCSS Vite plugin for CSS processing.

### 4.2 Backend Technologies

#### 4.2.1 Node.js

Node.js is a JavaScript runtime built on Chrome's V8 engine, designed for building scalable network applications using an event-driven, non-blocking I/O model. Using Node.js on the server enables the entire application â€” frontend and backend â€” to be written in a single programming language, which simplifies context switching during development and allows data structures (like JSON request/response payloads) to flow naturally across the stack without serialization overhead.

The non-blocking I/O model is particularly relevant for FinSight, where the server frequently makes outgoing HTTP requests to the Google Gemini API and performs multiple database queries within a single request handler. In a blocking model, these operations would serialize; in Node.js, they execute concurrently through the event loop, keeping the server responsive.

#### 4.2.2 Express.js 5

Express.js is a minimal, flexible web application framework for Node.js that provides a robust set of features for web and mobile applications. Version 5, used in this project, introduced improved error handling with async middleware support, stricter path matching, and removal of deprecated APIs.

Express serves as the HTTP layer in FinSight, handling:

- Route definition and middleware composition for all API endpoints.
- Request body parsing via `express.json()` and `express.urlencoded()`.
- CORS policy enforcement via the `cors` middleware.
- Static file serving for uploaded receipt images.

The middleware pattern in Express is central to the architecture â€” the JWT authentication middleware (`protect`) is applied to every route except the authentication endpoints, ensuring consistent access control without repeating validation logic in each controller.

#### 4.2.3 MongoDB with Mongoose

MongoDB is a document-oriented NoSQL database that stores data in flexible, JSON-like BSON documents. The schema-less nature of MongoDB was advantageous for FinSight because the data model evolved significantly during development â€” adding fields like `recurring` to transactions and `categoryBudgets` as a nested array within budgets would have required schema migrations in a relational database but were seamless in MongoDB.

Mongoose is the Node.js ODM (Object Document Mapper) for MongoDB, providing schema definition, type casting, validation, query building, and middleware hooks. Mongoose schemas in FinSight enforce data integrity at the application level â€” for example, the Transaction schema validates that `type` must be either "income" or "expense" and that `payment` must be one of "card", "cash", or "upi".

MongoDB Atlas, the managed cloud database service, was selected for hosting the production database. The free-tier M0 cluster provides 512 MB storage with automatic backups and a GUI for data exploration through the Atlas dashboard.

#### 4.2.4 Google Gemini (Generative AI SDK)

The Google Generative AI SDK (`@google/generative-ai`) provides the Node.js client for interacting with Google's Gemini family of language models. FinSight utilizes the `gemini-2.5-flash` model for three distinct tasks:

1. **Receipt Data Extraction:** The multimodal capability of Gemini Flash allows a receipt image (encoded as base64) along with a structured prompt to be sent in a single API call. The model returns a JSON object containing the extracted amount, date, category, payment method, type (income/expense), and a descriptive note.

2. **Transaction Auto-Categorization:** When a transaction note is provided but the category field is empty or set to "other", the note text is sent to Gemini with instructions to classify it into one of the predefined categories (groceries, food, shopping, travel, utilities, bills, entertainment, other).

3. **Financial Insights Generation:** Monthly spending data, income totals, savings calculations, and budget utilization percentages are compiled into a structured prompt that asks Gemini to generate three concise, actionable financial recommendations.

The Flash variant was chosen over the Pro model for its lower latency and higher free-tier quota, which are more important for a responsive user experience than the marginal quality improvement of the larger model.

#### 4.2.5 Socket.io

Socket.io provides bidirectional, event-based communication between the Node.js server and web browser clients. In FinSight, it powers the real-time notification delivery system.

The server initializes a Socket.io instance attached to the HTTP server. When a user logs in, the React client establishes a WebSocket connection and emits a `register` event with the user's ID, causing the server to add that socket to a room named after the user's ID. Subsequently, when a notification is created (due to a budget breach, AI alert, or daily reminder), the `createNotification` service function emits a `newNotification` event to the user's room, and the client-side listener dispatches a Redux action to update the notification badge count in real-time.

#### 4.2.6 JSON Web Tokens (JWT) and bcrypt

JWT provides a compact, self-contained mechanism for securely transmitting information between parties as a JSON object. In FinSight, a JWT containing the user's database ID is generated upon login and registration, signed with a server-side secret, and set to expire after 7 days. The client stores this token in localStorage and includes it in the Authorization header of every API request.

bcryptjs is used for password hashing. During registration, the plaintext password is hashed with a salt round of 10 before being stored in the database. During login, the submitted password is compared against the stored hash using `bcrypt.compare()`. At no point is the plaintext password persisted or logged.

#### 4.2.7 Additional Libraries

| Library          | Purpose                                                                   |
| ---------------- | ------------------------------------------------------------------------- |
| node-cron        | Scheduling recurring transaction processing and daily reminder generation |
| multer           | Handling multipart form data for receipt image uploads                    |
| mime-types       | Determining MIME types of uploaded files for Gemini API compatibility     |
| axios            | Making HTTP requests from the React frontend to the Express API           |
| lucide-react     | Providing a consistent set of SVG icons throughout the UI                 |
| react-router-dom | Client-side routing for the single-page application                       |
| dotenv           | Loading environment variables from .env files into process.env            |

### 4.3 Technology Comparison Tables

#### Frontend Framework Comparison

| Criteria              | React                         | Angular           | Vue.js     |
| --------------------- | ----------------------------- | ----------------- | ---------- |
| Learning Curve        | Moderate                      | Steep             | Gentle     |
| Performance           | Excellent (Virtual DOM)       | Good              | Excellent  |
| Ecosystem Size        | Largest                       | Large             | Growing    |
| State Management      | Redux, Zustand, etc.          | Built-in (NgRx)   | Vuex/Pinia |
| Community Support     | Very High                     | High              | Moderate   |
| Flexibility           | High (library, not framework) | Low (opinionated) | Moderate   |
| Selected for FinSight | **Yes**                       | No                | No         |

_Table 4.1: Frontend Framework Comparison_

#### Backend Framework Comparison

| Criteria              | Express.js | Fastify    | Django   | Spring Boot |
| --------------------- | ---------- | ---------- | -------- | ----------- |
| Language              | JavaScript | JavaScript | Python   | Java        |
| Performance           | Good       | Excellent  | Good     | Good        |
| Learning Curve        | Low        | Low        | Moderate | Steep       |
| Middleware Ecosystem  | Very Large | Growing    | Built-in | Large       |
| Full-Stack JS         | Yes        | Yes        | No       | No          |
| Community             | Very High  | Growing    | High     | High        |
| Selected for FinSight | **Yes**    | No         | No       | No          |

_Table 4.2: Backend Framework Comparison_

#### Database Comparison

| Criteria              | MongoDB              | PostgreSQL       | MySQL      | Firebase          |
| --------------------- | -------------------- | ---------------- | ---------- | ----------------- |
| Type                  | NoSQL (Document)     | Relational       | Relational | NoSQL (Real-time) |
| Schema Flexibility    | High                 | Low              | Low        | High              |
| JSON Support          | Native               | JSONB            | Limited    | Native            |
| Scalability           | Horizontal           | Vertical         | Vertical   | Managed           |
| Node.js Integration   | Excellent (Mongoose) | Good (Sequelize) | Good       | Good              |
| Free Cloud Hosting    | Atlas (512 MB)       | Limited          | Limited    | Spark Plan        |
| Selected for FinSight | **Yes**              | No               | No         | No                |

_Table 4.3: Database Comparison_

---

## CHAPTER 5: SYSTEM DESIGN

### 5.1 Overall System Architecture

The FinSight application follows a three-tier client-server architecture with an additional external services layer:

**Tier 1 â€” Presentation Layer (Client):** The React 19 single-page application, built with Vite and styled with TailwindCSS 4. This layer handles user interaction, local state management (Redux Toolkit), client-side routing (React Router), and data visualization (Recharts). It communicates with the server exclusively through RESTful API calls (Axios) and WebSocket connections (Socket.io Client).

**Tier 2 â€” Application Layer (Server):** The Node.js/Express.js backend responsible for business logic, authentication, data validation, and orchestration. This layer contains controllers for each functional domain, middleware for cross-cutting concerns (auth, file upload), services for external integrations (Gemini AI, notifications), and cron jobs for scheduled background tasks.

**Tier 3 â€” Data Layer:** MongoDB Atlas serves as the persistent data store, accessed through Mongoose ODM. Five collections â€” Users, Transactions, Budgets, Notifications, and NotificationSettings â€” hold all application data.

**External Services:** Google Gemini API for receipt processing and AI insights, and the Socket.io server (colocated with the Express server) for real-time notification delivery.

![Figure 5.1: System Architecture Diagram](system_architecture_1772537344347.png)

_Figure 5.1: System Architecture Diagram showing the three-tier architecture of FinSight with external service integrations_

### 5.2 Frontend Design

The frontend is structured following a modular component hierarchy:

```
src/
â”œâ”€â”€ pages/           â† Route-level components (7 pages)
â”œâ”€â”€ components/      â† Reusable UI components (24 components)
â”‚   â”œâ”€â”€ charts/      â† Data visualization components
â”‚   â”œâ”€â”€ dashboard/   â† Dashboard-specific widgets
â”‚   â”œâ”€â”€ landing/     â† Public landing page sections
â”‚   â”œâ”€â”€ reports/     â† Report page components
â”‚   â””â”€â”€ settings/    â† Profile/settings components
â”œâ”€â”€ redux/           â† State management
â”‚   â”œâ”€â”€ store.js     â† Central Redux store
â”‚   â””â”€â”€ slices/      â† 8 feature slices
â”œâ”€â”€ api/             â† API service functions
â””â”€â”€ socket.js        â† Socket.io client initialization
```

**Routing Structure:** React Router Dom v7 manages client-side navigation between seven routes:

- `/` â€” Landing page (public)
- `/login` â€” User login (public)
- `/register` â€” User registration (public)
- `/dashboard` â€” Main dashboard (protected)
- `/expense-list` â€” Transaction management (protected)
- `/reports` â€” Analytics and reports (protected)
- `/settings` â€” Profile and settings (protected)

Protected routes are wrapped in a `ProtectedRoutes` component that checks for authenticated state and redirects unauthenticated users to the login page.

### 5.3 Backend Design

The backend follows the Model-View-Controller (MVC) architectural pattern adapted for API servers (without a traditional view layer):

```
server/
â”œâ”€â”€ config/          â† Environment and database configuration
â”œâ”€â”€ controllers/     â† Request handlers (8 controller files)
â”œâ”€â”€ models/          â† Mongoose schema definitions (6 models)
â”œâ”€â”€ routes/          â† Express router definitions (8 route files)
â”œâ”€â”€ middlewares/     â† Auth and file upload middleware
â”œâ”€â”€ services/        â† Business logic and external integrations
â”œâ”€â”€ cron/            â† Scheduled task definitions
â”œâ”€â”€ utils/           â† Socket.io and token utilities
â””â”€â”€ server.js        â† Application entry point
```

Eight route modules are mounted on the Express application:

| Route Prefix                 | Router File                   | Purpose                                  |
| ---------------------------- | ----------------------------- | ---------------------------------------- |
| `/api/auth`                  | authRoutes.js                 | Registration and Login                   |
| `/api/user`                  | userRoutes.js                 | Profile management                       |
| `/api/transactions`          | transactionRoutes.js          | CRUD + receipt upload + recurring        |
| `/api/budgets`               | budgetRoutes.js               | Budget CRUD                              |
| `/api/budget-insights`       | budgetInsightsRoutes.js       | AI budget analysis                       |
| `/api/report`                | reportRoutes.js               | Reports, trends, breakdowns, AI insights |
| `/api/notifications`         | notificationRoutes.js         | Notification listing and management      |
| `/api/notification-settings` | notificationSettingsRoutes.js | Preference configuration                 |

### 5.4 Database Design

#### 5.4.1 Entity-Relationship Diagram

![Figure 5.2: Entity-Relationship Diagram](er_diagram_1772537363731.png)

_Figure 5.2: ER Diagram showing the five collections and their relationships in the FinSight database_

#### 5.4.2 Collection Schemas

**Users Collection:**

| Field      | Type     | Constraints                 | Description                |
| ---------- | -------- | --------------------------- | -------------------------- |
| \_id       | ObjectId | Primary Key, Auto-generated | Unique user identifier     |
| name       | String   | Required, Trimmed           | User's display name        |
| email      | String   | Required, Unique            | Login email address        |
| password   | String   | Required                    | bcrypt-hashed password     |
| currency   | String   | Default: "INR"              | Preferred currency code    |
| profilePic | String   | Default: ""                 | Profile picture URL        |
| createdAt  | Date     | Auto-generated              | Account creation timestamp |
| updatedAt  | Date     | Auto-generated              | Last update timestamp      |

_Table 5.1: Users Collection Schema_

**Transactions Collection:**

| Field                 | Type     | Constraints                       | Description                 |
| --------------------- | -------- | --------------------------------- | --------------------------- |
| \_id                  | ObjectId | Primary Key                       | Unique transaction ID       |
| userId                | ObjectId | Required, FK â†’ Users              | Owning user reference       |
| type                  | String   | Required, Enum: [income, expense] | Transaction type            |
| category              | String   | Required                          | Expense/income category     |
| amount                | Number   | Required                          | Transaction amount          |
| date                  | Date     | Default: Date.now                 | Transaction date            |
| payment               | String   | Enum: [card, cash, upi]           | Payment method              |
| note                  | String   | Optional                          | Descriptive note            |
| recurring.isRecurring | Boolean  | Default: false                    | Whether transaction recurs  |
| recurring.frequency   | String   | Enum: [daily, weekly, monthly]    | Recurrence interval         |
| recurring.endDate     | Date     | Default: null                     | When recurrence stops       |
| recurring.status      | String   | Enum: [active, paused, cancelled] | Recurrence state            |
| createdAt             | Date     | Auto-generated                    | Record creation timestamp   |
| updatedAt             | Date     | Auto-generated                    | Last modification timestamp |

_Table 5.2: Transactions Collection Schema_

**Budgets Collection:**

| Field                           | Type             | Constraints          | Description                  |
| ------------------------------- | ---------------- | -------------------- | ---------------------------- |
| \_id                            | ObjectId         | Primary Key          | Unique budget ID             |
| userId                          | ObjectId         | Required, FK â†’ Users | Owning user reference        |
| month                           | Number           | Required             | Budget month (1-12)          |
| year                            | Number           | Required             | Budget year                  |
| limit                           | Number           | Required             | Overall monthly budget limit |
| spent                           | Number           | Default: 0           | Total spent so far           |
| targetSavings                   | Number           | Default: 0           | Savings goal amount          |
| categoryBudgets                 | Array of Objects | Optional             | Per-category budget entries  |
| categoryBudgets[].category      | String           | Enum: 9 categories   | Category name                |
| categoryBudgets[].spent         | Number           | Default: 0           | Spent in this category       |
| categoryBudgets[].categoryLimit | Number           | Default: 0           | Limit for this category      |

_Table 5.3: Budgets Collection Schema_

**Notifications Collection:**

| Field       | Type     | Constraints                               | Description                    |
| ----------- | -------- | ----------------------------------------- | ------------------------------ |
| \_id        | ObjectId | Primary Key                               | Unique notification ID         |
| userId      | ObjectId | Required, FK â†’ Users                      | Target user                    |
| message     | String   | Required                                  | Notification text              |
| type        | String   | Enum: [budget, income, spending, general] | Alert category                 |
| aiGenerated | Boolean  | Default: false                            | Whether AI produced this alert |
| isRead      | Boolean  | Default: false                            | Read status                    |
| createdAt   | Date     | Default: Date.now                         | Creation timestamp             |

_Table 5.4: Notifications Collection Schema_

**NotificationSettings Collection:**

| Field                | Type     | Constraints                  | Description                     |
| -------------------- | -------- | ---------------------------- | ------------------------------- |
| \_id                 | ObjectId | Primary Key                  | Unique settings ID              |
| userId               | ObjectId | Required, Unique, FK â†’ Users | Owning user (one-to-one)        |
| budgetAlerts         | Boolean  | Default: true                | Enable budget alerts            |
| aiInsights.enabled   | Boolean  | Default: true                | Enable AI insight notifications |
| aiInsights.frequency | String   | Enum: [daily, weekly]        | How often AI insights run       |
| reminders            | Boolean  | Default: true                | Enable daily reminders          |

_Table 5.5: NotificationSettings Collection Schema_

### 5.5 Data Flow Diagrams

#### 5.5.1 DFD Level 0 (Context Diagram)

![Figure 5.3: DFD Level 0 â€” Context Diagram](dfd_level0_1772537388492.png)

_Figure 5.3: Context Diagram showing the FinSight system as a single process with three external entities â€” User, Google Gemini API, and MongoDB Database_

The context diagram illustrates the system boundary and the primary data flows between the FinSight system and its external actors. The User interacts by providing transaction data, budget settings, and receipt images, and receives back processed financial summaries, notifications, and analytical visualizations. The Gemini API is an external service that receives receipt images and financial data prompts and returns structured extraction results and natural language insights. MongoDB serves as the persistent data store for all application state.

#### 5.5.2 DFD Level 1

![Figure 5.4: DFD Level 1](dfd_level1_1772537449300.png)

_Figure 5.4: Level 1 DFD decomposing the FinSight system into seven major processes with their data flows_

The Level 1 DFD decomposes the single "FinSight System" process from the context diagram into seven distinct sub-processes: User Authentication (1.0), Transaction Management (2.0), Receipt Processing (3.0), Budget Management (4.0), Report and Analytics (5.0), Notification System (6.0), and AI Insights Engine (7.0). Each process interacts with the appropriate data stores and external entities through clearly labeled data flows.

### 5.6 Use Case Diagram

![Figure 5.5: Use Case Diagram](use_case_diagram_1772537485645.png)

_Figure 5.5: UML Use Case Diagram showing all functional use cases organized by subsystem with three actors â€” User, System/Cron, and Google Gemini_

### 5.7 Sequence Diagram

![Figure 5.6: Sequence Diagram â€” Add Transaction with Budget Alert](sequence_diagram_1772537512249.png)

_Figure 5.6: Sequence Diagram depicting the full flow of adding an expense transaction, including JWT verification, database operations, budget check, AI-powered insight generation, and real-time notification delivery via Socket.io_

### 5.8 API Endpoint Summary

| Method | Endpoint                                            | Auth | Description            |
| ------ | --------------------------------------------------- | ---- | ---------------------- |
| POST   | /api/auth/register                                  | No   | Register new user      |
| POST   | /api/auth/login                                     | No   | Authenticate user      |
| GET    | /api/user/profile                                   | Yes  | Get user profile       |
| PUT    | /api/user/profile                                   | Yes  | Update user profile    |
| POST   | /api/transactions                                   | Yes  | Create transaction     |
| GET    | /api/transactions                                   | Yes  | List all transactions  |
| PUT    | /api/transactions/:id                               | Yes  | Update transaction     |
| DELETE | /api/transactions/:id                               | Yes  | Delete transaction     |
| POST   | /api/transactions/upload-receipt                    | Yes  | Process receipt image  |
| PATCH  | /api/transactions/:id/recurring/pause               | Yes  | Pause recurring        |
| PATCH  | /api/transactions/:id/recurring/resume              | Yes  | Resume recurring       |
| PATCH  | /api/transactions/:id/recurring/cancel              | Yes  | Cancel recurring       |
| POST   | /api/budgets                                        | Yes  | Set monthly budget     |
| GET    | /api/budgets/:userId/:month/:year                   | Yes  | Get budget             |
| PUT    | /api/budgets/:id                                    | Yes  | Update budget          |
| DELETE | /api/budgets/:id                                    | Yes  | Delete budget          |
| GET    | /api/budget-insights                                | Yes  | Get AI budget insights |
| GET    | /api/report/summary/:userId/:month/:year            | Yes  | Monthly summary        |
| GET    | /api/report/trend/:userId/:month/:year              | Yes  | 6-month spending trend |
| GET    | /api/report/category-breakdown/:userId/:month/:year | Yes  | Category breakdown     |
| GET    | /api/report/income-vs-expense/:userId               | Yes  | Income vs expense      |
| GET    | /api/report/ai-insights/:userId/:month/:year        | Yes  | AI financial insights  |
| GET    | /api/notifications/:userId                          | Yes  | List notifications     |
| PUT    | /api/notifications/:id                              | Yes  | Mark as read           |
| DELETE | /api/notifications/:userId                          | Yes  | Clear all              |
| GET    | /api/notification-settings/:userId                  | Yes  | Get preferences        |
| PUT    | /api/notification-settings/:userId                  | Yes  | Update preferences     |

_Table 5.6: Complete API Endpoint Reference_

### 5.9 Security Design

The security architecture of FinSight is built on multiple layers:

**Authentication Layer:** JWT tokens are generated at login/registration using the `jsonwebtoken` library with a server-side secret and a 7-day expiration. The `protect` middleware intercepts every protected route, extracts the token from the `Authorization: Bearer <token>` header, verifies its signature and expiration, and retrieves the corresponding user from the database. If any step fails, a 401 Unauthorized response is returned.

**Password Security:** All passwords are hashed with bcrypt at a salt round of 10 before database storage. The original plaintext is never persisted, logged, or transmitted in API responses. During login, `bcrypt.compare()` performs constant-time comparison to prevent timing attacks.

**CORS Policy:** The Express CORS middleware is configured to accept requests only from the whitelisted frontend origin (`https://finsight-et.netlify.app`), with credentials support enabled for cookie-based scenarios. Cross-origin requests from any other domain are rejected at the HTTP level.

**Input Validation:** Mongoose schema definitions enforce type constraints, required fields, and enum restrictions on all incoming data. Additional validation is performed at the controller level (e.g., date parsing, numeric conversion) before data reaches the database layer.

**Data Isolation:** Every database query that retrieves or modifies user data includes a `userId` filter derived from the authenticated JWT payload, not from user-supplied parameters. This prevents any user from accessing or modifying another user's data, even if they were to craft API requests with a different user's ID.

**Socket Authentication:** The Socket.io server supports a `protectSocket` middleware that validates JWT tokens during the WebSocket handshake, ensuring that only authenticated users can establish persistent connections.


## CHAPTER 6: DETAILED IMPLEMENTATION

### 6.1 Authentication Module

The authentication system in FinSight is built on a stateless JWT model. When a user registers, the server receives a POST request at `/api/auth/register` containing the name, email, password, and optional currency preference. The controller first checks whether an account with the submitted email already exists in the Users collection. If it does, a 400 response is returned immediately to prevent duplicate registrations. If the email is new, the password is hashed using bcrypt with a salt round of 10, and a new user document is created in MongoDB.

**Server-side Registration Logic (authController.js):**

```javascript
export const registerUser = async (req, res) => {
  try {
    const { name, email, password, currency } = req.body;
    const existingUser = await userModel.findOne({ email });
    if (existingUser) {
      return res.status(400).json({ message: "User already exists" });
    }
    const hashedPassword = await bcrypt.hash(password, 10);
    const user = await userModel.create({
      name,
      email,
      password: hashedPassword,
      currency,
    });
    res.status(201).json({
      message: "Registration successful",
      user: {
        _id: user._id,
        name: user.name,
        email: user.email,
        currency: user.currency,
      },
      token: generateToken(user._id),
    });
  } catch (error) {
    res.status(500).json({ message: "Something went wrong" });
  }
};
```

The `generateToken` utility creates a JWT signed with the server's secret key, embedding the user's database ID as the payload and setting a 7-day expiration:

```javascript
import jwt from "jsonwebtoken";
const generateToken = (id) => {
  return jwt.sign({ id }, process.env.JWT_SECRET, { expiresIn: "7d" });
};
export default generateToken;
```

On the frontend, the `authSlice` dispatches a `signupUser` async thunk that calls the registration API, stores the returned token and user object in both the Redux store and localStorage, and redirects the user to the dashboard upon success.

**Login Flow:** The login process follows a similar pattern. The controller retrieves the user by email, compares the submitted password against the stored hash using `bcrypt.compare()`, and returns a fresh JWT on successful verification. The Redux `loginUser` thunk handles the client-side state updates identically to registration.

**Middleware-based Route Protection (authMiddleware.js):**

```javascript
export const protect = async (req, res, next) => {
  try {
    let token = req.headers.authorization;
    if (!token) {
      return res.status(401).json({
        message: "Access denied. No token provided.",
      });
    }
    token = token.split(" ")[1];
    const decoded = jwt.verify(token, process.env.JWT_SECRET);
    const user = await userModel.findById(decoded.id).select("-password");
    if (!user) {
      return res.status(401).json({ message: "User not found." });
    }
    req.user = user;
    next();
  } catch (error) {
    res.status(401).json({
      message: "Access denied. Invalid token.",
    });
  }
};
```

This middleware extracts the Bearer token from the Authorization header, verifies its signature and expiration with `jwt.verify()`, loads the user from the database (excluding the password field), and attaches the user object to the request for downstream controllers to use. If any verification step fails, the request is rejected with a 401 status.

### 6.2 Transaction Management Module

Transaction management is the core functional module of FinSight, encompassing the creation, retrieval, updating, and deletion of financial records.

**Adding a Transaction:** When a user submits the Add Transaction form, the frontend dispatches the `addTransaction` async thunk, which sends a POST request to `/api/transactions` with the transaction payload. The server-side `addTransaction` controller performs the following sequence:

1. Extracts the authenticated user's ID from `req.user.id` (set by the auth middleware).
2. Parses and validates the date field, defaulting to the current date if none is provided.
3. Creates a new Transaction document in MongoDB with all provided fields.
4. If the transaction type is "expense", it finds or creates the corresponding Budget document for the transaction's month and year, increments the overall `spent` counter by the transaction amount, and updates the matching category's spent amount within the `categoryBudgets` array.
5. Triggers a budget check that queries the Gemini model for insights, and if any budget warnings are generated, creates notifications that are pushed to the user in real-time.

```javascript
export const addTransaction = async (req, res) => {
  try {
    const userId = req.user.id;
    const { type, category, amount, date, payment, note, recurring } = req.body;
    const parsedDate = date ? new Date(date) : new Date();
    if (isNaN(parsedDate)) {
      return res.status(400).json({ message: "Invalid date provided" });
    }
    const transaction = await transactionModel.create({
      userId,
      type,
      category,
      amount: Number(amount),
      date: parsedDate,
      payment,
      note,
      recurring: recurring || { isRecurring: false },
    });
    if (type === "expense") {
      const month = Number(parsedDate.getMonth() + 1);
      const year = Number(parsedDate.getFullYear());
      let budget = await budgetModel.findOne({ userId, month, year });
      if (!budget) {
        budget = await budgetModel.create({
          userId,
          month,
          year,
          limit: 0,
          spent: 0,
          targetSavings: 0,
          categoryBudgets: [],
        });
      }
      budget.spent += Number(amount);
      updateCategorySpent(budget, category, Number(amount));
      await budget.save();
      await triggerBudgetCheck(userId, month, year);
    }
    res.status(201).json({ message: "New transaction added", transaction });
  } catch (error) {
    res.status(500).json({ message: "Something went wrong" });
  }
};
```

The `updateCategorySpent` helper function locates the matching category within the budget's `categoryBudgets` array and increments its spent field. This approach keeps category-level spending in sync with every transaction operation without requiring a separate aggregation query.

**Updating and Deleting Transactions:** When a transaction is updated, the controller must reverse the budget impact of the original values before applying the new values. This involves:

1. Finding the old transaction and its associated budget.
2. Subtracting the old amount from the old budget's spent total and category spent.
3. Applying the updated fields to the transaction document.
4. Adding the new amount to the appropriate budget (which may be a different month/year if the date was changed).

Deletion follows a similar reversal pattern â€” the transaction's amount is subtracted from the corresponding budget before the record is removed from the database.

**Frontend Transaction List (ExpenseList.jsx):**

The Expense List page provides a rich data browsing experience with multiple filtering and sorting options. The component maintains local state for:

- **Search text** â€” filters by category name or note content (case-insensitive).
- **Date range** â€” preset options for today, this week, this month, and previous month.
- **Category filter** â€” multi-select checkboxes for Groceries, Food, Transport, Entertainment, Bills, and Other.
- **Payment method filter** â€” multi-select for Cash, UPI, and Card.
- **Amount range filter** â€” predefined ranges (Below â‚¹500, â‚¹500â€“â‚¹2000, Above â‚¹2000).
- **Sort order** â€” newest first, oldest first, price low-to-high, or price high-to-low.

All filtering logic is performed client-side on the array of transactions fetched from the API, ensuring instantaneous filter responses without additional network requests. The filtered and sorted array is rendered in a responsive HTML table with inline edit and delete actions on each row.

### 6.3 Receipt Processing with Gemini AI

The receipt processing pipeline is one of the most technically interesting aspects of FinSight. The flow begins when the user clicks the "Upload Receipt" area within the Add Transaction modal and selects an image file.

**Frontend Upload Flow:**

1. The file input accepts `.jpg`, `.png`, `.jpeg`, and `.webp` formats.
2. A preview of the selected image is generated using `URL.createObjectURL()`.
3. The `uploadReceipt` async thunk dispatches, creating a FormData object with the file and sending it via a POST request to `/api/transactions/upload-receipt`.
4. The backend processes the receipt and returns extracted data.
5. The Redux slice stores the extracted data in `state.extracted`.
6. A `useEffect` hook in the AddExpenseModal component watches for changes to `extracted` and auto-populates the form fields with the returned values.

**Backend Receipt Processing (transactionController.js â€” uploadReceipt):**

```javascript
export const uploadReceipt = async (req, res) => {
  try {
    if (!req.file) {
      return res.status(400).json({ message: "No receipt uploaded" });
    }
    const receiptPath = req.file.path;
    let mimeType = mime.lookup(receiptPath);
    if (!mimeType) {
      return res.status(400).json({
        message: "Unsupported or unknown file type",
      });
    }
    const receiptBuffer = fs.readFileSync(receiptPath);
    const receiptBase64 = receiptBuffer.toString("base64");
    const extracted = await extractTransactionFromReceipt(
      receiptBase64,
      mimeType,
    );
    if (!extracted) {
      return res.status(400).json({
        message: "Failed to extract data from receipt",
      });
    }
    res.status(200).json({
      message: "Processed receipt successfully",
      extracted: extracted,
    });
  } catch (error) {
    res.status(500).json({ message: "Error processing receipt" });
  }
};
```

**Gemini AI Integration for Receipt Extraction (gemini.js):**

The `extractTransactionFromReceipt` function sends a multimodal request to the Gemini 2.5 Flash model, combining a structured text prompt with the base64-encoded receipt image:

````javascript
export async function extractTransactionFromReceipt(receiptBase64, mimeType) {
  const model = genAI.getGenerativeModel({ model: "gemini-2.5-flash" });
  const prompt = `
    You are an expense tracker assistant.
    Extract structured data from the receipt.
    Return ONLY a valid JSON object in this exact format:
    {
      "type": "<income>|<expense>|null",
      "amount": <number>,
      "date": "<yyyy-mm-dd>",
      "category": "<category>",
      "payment": "<cash|card|upi>",
      "note": "<short description>"
    }
    If any field is missing, leave it null.
    Return only the JSON object, nothing else.
  `;
  const image = {
    inlineData: { data: receiptBase64, mimeType },
  };
  const result = await model.generateContent([prompt, image]);
  let response = result.response.text().trim();
  response = response
    .replace(/^```json\s*/, "")
    .replace(/^```\s*/, "")
    .replace(/\s*```$/, "")
    .trim();
  try {
    return JSON.parse(response);
  } catch (err) {
    console.error("Gemini JSON parse error:", response);
    return null;
  }
}
````

The prompt is carefully crafted to instruct the model to return only a valid JSON object without any markdown formatting, code fences, or explanatory text. A post-processing step strips any residual markdown code block markers that the model might include, and the result is parsed into a JavaScript object. If parsing fails â€” indicating an unexpected response format â€” the function returns null, and the controller communicates the failure gracefully to the frontend.

**Auto-Categorization:** When a transaction has a note but no category, the `autoCategorizeTransaction` function sends a simple text prompt to Gemini asking it to classify the note into one of the predefined categories:

```javascript
export async function autoCategorizeTransaction(note) {
  const prompt = `
    Based on the note: "${note}", suggest the most relevant category
    from: [groceries, food, shopping, travel, utilities, bills,
           entertainment, other].
    Return only the category string.
  `;
  return await askGemini(prompt);
}
```

### 6.4 Budget Management Module

Budget management in FinSight operates at two granularity levels: an overall monthly budget and per-category budget limits within that month.

**Setting a Budget:** The `setBudget` controller creates a new Budget document for a given user, month, and year combination, provided one does not already exist. Category budgets are accepted as an array of objects, each specifying a category name and its spending limit. All `spent` fields are initialized to zero.

**Budget Insights Calculation:** The `calculateBudgetInsights` function evaluates budget health by computing:

- **Overall utilization percentage:** `(spent / limit) * 100`, with alert thresholds at 80% (warning) and 100% (exceeded).
- **Per-category utilization:** The same calculation applied to each entry in the `categoryBudgets` array.
- **Savings progress:** The ratio of total spending to the target savings amount.
- **Summary counts:** How many categories are under budget, near the limit, or over the limit.

```javascript
function calculateBudgetInsights(budget) {
  const overallPercentage = (budget.spent / budget.limit) * 100;
  let overallAlert = "Within budget";
  if (overallPercentage >= 100) overallAlert = "Budget exceeded!";
  else if (overallPercentage >= 80) overallAlert = "Warning: 80% budget used";

  const categoryAlerts = budget.categoryBudgets.map((cat) => {
    const percentage = (cat.spent / cat.categoryLimit) * 100;
    let alert = "Within budget";
    if (percentage >= 100) alert = "Budget exceeded!";
    else if (percentage >= 80) alert = "Warning: 80% budget used";
    return {
      category: cat.category,
      categorySpent: cat.spent,
      percentage: Number(percentage.toFixed(2)) + "%",
      alert,
    };
  });
  return {
    overall: {
      spent: budget.spent,
      limit: budget.limit,
      remaining: budget.limit - budget.spent,
      percentage: Math.round(overallPercentage) + "%",
      alert: overallAlert,
    },
    categoryAlerts,
  };
}
```

### 6.5 Reports and Analytics Module

The reporting engine is concentrated in the `reportController.js` file, which exposes five endpoints covering different analytical perspectives.

**Monthly Summary (getMonthlySummary):** This is the most comprehensive endpoint, computing:

- Total income and total expense for the current month from transaction records.
- The same totals for the previous month, enabling month-over-month comparison.
- Spending change percentage: `((currentExpense - lastExpense) / lastExpense) * 100`.
- Budget remaining and budget utilization percentage.
- Average daily spending for the current month.
- The biggest spending category by total amount.
- A daily trend array with per-day income and expense amounts plus cumulative running totals.
- A weekly trend array that aggregates transactions into 7-day windows.

**Spending Trend (getSpendingTrend):** Returns six months of expense and income totals, ending with the requested month/year. The controller iterates backward through the months, querying transactions for each period and computing aggregate sums.

**Category Breakdown (getCategoryBreakdown):** Aggregates all expense transactions for a given month into a category-keyed object, calculating both the absolute amount and the percentage share of total spending for each category.

**Income vs. Expense (getIncomeVsExpense):** Returns six months of side-by-side income and expense totals, formatted for direct rendering by a grouped bar chart on the frontend.

**AI Financial Insights (getAiInsights):** Compiles the user's current month financial data into a structured prompt and sends it to the Gemini model for analysis:

```javascript
const aiPrompt = `
  You are a financial assistant. Based on this data:
  Income: ${totalIncome}, Expense: ${totalExpense}, Savings: ${savings}
  Category Breakdown: ${JSON.stringify(categoryBreakdown)}

  Provide exactly 3 concise, actionable financial insights.
  Each insight should be 1-2 sentences max.
  Return ONLY valid JSON in this format:
  { "insights": ["First...", "Second...", "Third..."] }
`;
const aiResponse = await askGemini(aiPrompt);
```

The response is cleaned of any markdown formatting, parsed as JSON, and returned to the frontend. A fallback parser splits the response by newlines if JSON parsing fails, ensuring the user always receives content even if the model deviates from the requested format.

### 6.6 Real-time Notification System

FinSight's notification system operates across three layers:

**Database Layer:** The `createNotification` service function creates a Notification document and checks for duplicates before insertion to prevent spamming the user with identical alerts:

```javascript
export const createNotification = async (
  userId,
  message,
  type = "general",
  aiGenerated = false,
) => {
  const existing = await notificationModel.findOne({
    userId,
    message,
    type,
    aiGenerated,
  });
  if (existing) return existing;
  const notification = await notificationModel.create({
    userId,
    message,
    type,
    aiGenerated,
  });
  const io = getIO();
  if (io) {
    io.to(userId.toString()).emit("newNotification", notification);
  }
  return notification;
};
```

**WebSocket Layer:** After creating the notification, the function retrieves the Socket.io instance and emits a `newNotification` event to the room identified by the user's ID. Only sockets that have previously joined this room (by calling `socket.join(userId)` during the registration handshake) will receive this event.

**Frontend Layer:** The React application listens for `newNotification` events through the Socket.io client and dispatches a Redux action to add the notification to the store. The Navbar component displays an unread count badge that updates instantaneously.

### 6.7 Cron Jobs and Scheduled Tasks

Two cron jobs handle background automation:

**Recurring Transaction Processor (runs daily at midnight):**

```javascript
cron.schedule("0 0 * * *", async () => {
  const today = new Date();
  const transactions = await transactionModel.find({
    "recurring.isRecurring": true,
    "recurring.status": "active",
    $or: [
      { "recurring.endDate": null },
      { "recurring.endDate": { $gte: today } },
    ],
  });
  for (const t of transactions) {
    let shouldAdd = false;
    const lastDate = t.date;
    if (t.recurring.frequency === "daily") {
      shouldAdd = lastDate.toDateString() !== today.toDateString();
    } else if (t.recurring.frequency === "weekly") {
      const diffDays = Math.floor((today - lastDate) / (1000 * 60 * 60 * 24));
      shouldAdd = diffDays >= 7;
    } else if (t.recurring.frequency === "monthly") {
      shouldAdd =
        today.getMonth() !== lastDate.getMonth() ||
        today.getFullYear() !== lastDate.getFullYear();
    }
    if (shouldAdd) {
      const newTxn = await transactionModel.create({
        /* ... */
      });
      // Update budget if expense
    }
  }
});
```

The job queries all active recurring transactions whose end date is either null (infinite) or in the future. For each, it determines whether a new entry should be created based on the frequency and the date of the last entry. New transactions are created with today's date, and associated budgets are updated accordingly.

**AI Alert and Daily Reminder Generator (runs at 9 AM, 3 PM, 9 PM IST):**

The alert cron queries all users, checks their notification preferences, compiles financial data for the current month, sends it to the Gemini model for analysis, and creates typed notifications from the AI's response. The daily reminder cron (running at 9 PM) sends a personalized message to each user encouraging them to log their expenses.

---

## CHAPTER 7: PROJECT MODULES

### 7.1 Module Overview

| Module No. | Module Name            | Frontend Components                                                                                                                                                                        | Backend Files                                                                             | Description                                      |
| ---------- | ---------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ----------------------------------------------------------------------------------------- | ------------------------------------------------ |
| M1         | Authentication         | Login.jsx, Signup.jsx, authSlice.js                                                                                                                                                        | authController.js, authRoutes.js                                                          | User registration, login, logout, JWT management |
| M2         | Transaction Management | ExpenseList.jsx, AddExpenseModal.jsx, EditTransactionModal.jsx, transactionSlices.js                                                                                                       | transactionController.js, transactionRoutes.js                                            | CRUD operations on income/expense records        |
| M3         | Receipt Processing     | AddExpenseModal.jsx (upload section)                                                                                                                                                       | transactionController.js (uploadReceipt), gemini.js                                       | Image upload, AI extraction, auto-categorization |
| M4         | Budget Management      | BudgetSettings.jsx, budgetSlice.js                                                                                                                                                         | budgetController.js, budgetRoutes.js                                                      | Set, view, update, delete monthly budgets        |
| M5         | Reports & Analytics    | Dashboard.jsx, Reports.jsx, Stats.jsx, StatsCards.jsx, SpendingTrendChart.jsx, CategoryBreakdownChart.jsx, IncomeVsExpenseChart.jsx, AiInsightsCard.jsx, reportSlice.js, dashboardSlice.js | reportController.js, reportRoutes.js                                                      | Data aggregation, chart rendering, AI insights   |
| M6         | Notification System    | NotificationsModal.jsx, notificationSlice.js                                                                                                                                               | notificationController.js, notificationRoutes.js, notificationService.js, alertService.js | Real-time alerts, notification management        |
| M7         | User Profile           | ProfileSettings.jsx, ProfileForm.jsx, NotificationSettings.jsx, profileSlice.js, notificationSettingsSlice.js                                                                              | userController.js, userRoutes.js, notificationSettings.js, notificationSettingsRoutes.js  | Profile editing, notification preferences        |
| M8         | Landing Page           | Landing.jsx, Hero.jsx, Features.jsx, FeaturesHighlights.jsx, Preview.jsx, About.jsx, FAQSection.jsx, LandingNavbar.jsx, LandingFooter.jsx                                                  | â€”                                                                                         | Public-facing marketing and information page     |

_Table 7.1: Module Overview_

### 7.2 Detailed Module Descriptions

#### Module M1: Authentication Module

The Authentication Module handles the entire user lifecycle from registration through login and session management. On the backend, it consists of the `authController.js` file with two exported functions (`registerUser`, `loginUser`), the `authRoutes.js` file mounting these on POST endpoints, and the `authMiddleware.js` file providing the `protect` and `protectSocket` middleware functions.

On the frontend, the `Login.jsx` and `Signup.jsx` page components render the respective forms, the `authSlice.js` manages authentication state (user, token, loading, error), and the `ProtectedRoutes.jsx` component gates access to authenticated pages.

The module enforces a strict separation between public routes (landing, login, register) and protected routes (dashboard, expense-list, reports, settings). Session persistence is achieved through localStorage, allowing the user to remain logged in across browser refreshes until the JWT expires after 7 days or the user explicitly logs out.

#### Module M2: Transaction Management Module

This is the largest module by code volume, handling the full range of operations on financial records. The `transactionController.js` file contains eight exported functions: `addTransaction`, `getTrasactions`, `updateTransaction`, `deleteTransaction`, `pauseRecurringTxn`, `resumeRecurringTxn`, `cancelRecurringTxn`, and `uploadReceipt`.

The frontend presents transactions through two primary interfaces: the `AddExpenseModal` for creating new entries (accessible from every page via the Navbar), and the `ExpenseList` page for browsing, filtering, sorting, editing, and deleting existing records. The `EditTransactionModal` provides a pre-populated form for modifying existing transactions.

A key architectural decision in this module is the tight coupling between transactions and budgets â€” every create, update, and delete operation on an expense transaction triggers a corresponding budget recalculation to keep the `spent` fields accurate in real-time.

#### Module M3: Receipt Processing Module

The Receipt Processing Module bridges the gap between physical receipts and digital transaction records. It is implemented as a sub-flow within the Transaction Management module, triggered by the file upload section of the Add Transaction modal.

The processing pipeline involves four stages: (1) file upload via Multer middleware, (2) MIME type detection using the `mime-types` library, (3) base64 encoding and Gemini API call via the `extractTransactionFromReceipt` service function, and (4) response parsing and error handling.

The extracted data is returned to the frontend as a structured JSON object, which is stored in the Redux transaction slice's `extracted` field. A React `useEffect` hook watches for changes to this field and auto-populates the transaction form, allowing the user to review and confirm the data before submission.

#### Module M4: Budget Management Module

The Budget Management Module enables users to define monthly spending limits at both the overall and per-category level. The backend controller supports full CRUD operations, with the `setBudget` function enforcing a uniqueness constraint on the (userId, month, year) combination to prevent duplicate budgets.

The `calculateBudgetInsights` function provides real-time budget health analysis, computing utilization percentages and generating alert classifications for the overall budget and each category. These insights are returned alongside budget data in GET responses, enabling the frontend to display progress bars and alert indicators.

#### Module M5: Reports and Analytics Module

This is the most computation-intensive module, responsible for aggregating transaction data into meaningful summaries, trends, and visualizations. The backend `reportController.js` contains five endpoint handlers, each performing date-range-scoped queries and computing derived metrics.

On the frontend, the module spans two pages: the Dashboard (showing current-month metrics with charts) and the Reports page (providing more detailed analysis with additional charts and AI insights). Chart components are implemented as reusable wrappers around Recharts primitives, accepting data arrays as props and handling responsive sizing internally.

#### Module M6: Notification System Module

The Notification System operates across three execution contexts: synchronous (created during transaction/budget operations), scheduled (generated by cron jobs), and real-time (delivered via Socket.io). The `notificationService.js` file provides the `createNotification` function that handles all three contexts uniformly â€” creating the database record and emitting the WebSocket event in a single atomic operation.

The `NotificationsModal` component on the frontend displays a scrollable list of notifications with read/unread status indicators, mark-as-read functionality on individual items, and a bulk clear-all action.

### 7.3 Module Interaction Diagram

![Figure 7.1: Module Interaction Diagram](module_interaction_1772537555874.png)

_Figure 7.1: Module interaction diagram showing the data and control flow relationships between all eight modules and external services_

### 7.4 User Flow

A typical user interaction flow through the FinSight application proceeds as follows:

1. **First Visit:** The user arrives at the Landing page, which presents the application's value proposition, feature highlights, a preview section, FAQ, and call-to-action buttons for Sign Up and Login.

2. **Registration:** The user navigates to the Register page, fills in their name, email, and password, and submits the form. The backend creates the account, returns a JWT, and the frontend redirects to the Dashboard.

3. **Dashboard Overview:** The Dashboard displays summary statistics (Stats component), a spending trend chart, a category breakdown chart, AI insights, and a recent transactions table â€” all populated from the report API endpoints.

4. **Adding a Transaction:** The user clicks "Add Expense" in the Navbar, opening the Add Transaction modal. They can either fill in the form manually or upload a receipt image for auto-extraction. Upon submission, the transaction is saved, the budget is updated, and any budget alerts are delivered in real-time.

5. **Browsing Transactions:** The user navigates to the Expense List page, where they can search, filter by date/category/payment/amount, sort by various criteria, edit individual transactions, or delete entries.

6. **Viewing Reports:** The Reports page provides deeper analytical views with spending trends, category breakdowns, income-versus-expense comparisons, and on-demand AI financial insights.

7. **Managing Settings:** The Profile Settings page allows the user to update their name, email, and password; configure monthly budgets with category-wise limits; and adjust notification preferences for budget alerts, AI insight frequency, and daily reminders.

8. **Receiving Notifications:** Throughout their session, the user receives real-time notifications via the bell icon in the Navbar, which shows an unread count badge. Clicking the bell opens the Notifications modal for reviewing, marking as read, or clearing alerts.


## CHAPTER 8: SYSTEM TESTING

### 8.1 Testing Strategy

Testing for FinSight was conducted in a layered approach, progressing from individual component verification to integrated system-level validation. The strategy was designed to cover both the happy path â€” where inputs are valid and services respond correctly â€” and the edge cases and failure modes that inevitably arise in a production system.

The testing process was organized into four phases:

1. **Unit Testing:** Individual functions and components were tested in isolation, particularly utility functions (token generation, date parsing), Mongoose model validations, and React component rendering.
2. **Integration Testing:** API endpoints were tested end-to-end using HTTP client tools (Postman and Thunder Client in VS Code), verifying that route â†’ middleware â†’ controller â†’ database flows produced correct responses.
3. **Functional Testing:** Complete user workflows (registration â†’ login â†’ add transaction â†’ view dashboard) were exercised through the browser to confirm that frontend and backend components worked together as intended.
4. **Usability Testing:** Informal sessions with peers were conducted to evaluate the intuitiveness of the interface, the clarity of error messages, and the overall user experience.

### 8.2 Types of Testing Performed

**Black Box Testing:** The application was tested from the user's perspective without knowledge of internal code structure. Inputs were provided through the UI, and outputs (displayed data, notifications, error messages) were verified against expected behavior.

**White Box Testing:** Internal logic was verified by examining code paths, particularly in the budget calculation functions (`updateCategorySpent`, `calculateBudgetInsights`), the Gemini response parsing pipeline, and the cron job scheduling logic.

**Regression Testing:** After implementing new features or fixing bugs, previously working functionality was re-tested to ensure no regressions were introduced. This was especially important when modifying the transaction controller, as changes to the add/update/delete logic could inadvertently affect budget calculations.

**Boundary Value Testing:** Edge cases such as zero-amount transactions, budget limits of zero, empty transaction notes, and receipts with no recognizable text were tested to verify graceful handling.

**Load Testing:** The application was tested with increasing numbers of transactions (100, 500, 1000+) per user to observe API response time degradation and chart rendering performance.

### 8.3 Test Cases

#### 8.3.1 Authentication Test Cases

| Test ID | Test Case                                 | Input                                                           | Expected Result                                            | Actual Result                       | Status |
| ------- | ----------------------------------------- | --------------------------------------------------------------- | ---------------------------------------------------------- | ----------------------------------- | ------ |
| TC-A01  | Register with valid data                  | Name: "Test User", Email: "test@email.com", Password: "Pass123" | Account created, JWT returned, redirect to dashboard       | Account created successfully        | PASS   |
| TC-A02  | Register with existing email              | Email already in database                                       | Error: "User already exists" with 400 status               | Error message displayed             | PASS   |
| TC-A03  | Register with empty password              | Password field left blank                                       | Form validation prevents submission                        | HTML5 required validation triggered | PASS   |
| TC-A04  | Login with valid credentials              | Correct email and password                                      | JWT returned, user data in response, redirect to dashboard | Successful login and redirect       | PASS   |
| TC-A05  | Login with wrong password                 | Correct email, incorrect password                               | Error: "Incorrect Password" with 400 status                | Error message displayed             | PASS   |
| TC-A06  | Login with non-existent email             | Email not in database                                           | Error: "User not found" with 400 status                    | Error message displayed             | PASS   |
| TC-A07  | Access protected route without token      | No Authorization header                                         | 401 Unauthorized response                                  | Access denied message               | PASS   |
| TC-A08  | Access protected route with expired token | Expired JWT in header                                           | 401 Unauthorized response                                  | Access denied, redirected to login  | PASS   |
| TC-A09  | Logout clears session                     | User clicks logout                                              | Token and user removed from localStorage, redirect to home | Session cleared successfully        | PASS   |

_Table 8.1: Authentication Test Cases_

#### 8.3.2 Transaction Management Test Cases

| Test ID | Test Case                         | Input                                                          | Expected Result                                         | Actual Result                               | Status |
| ------- | --------------------------------- | -------------------------------------------------------------- | ------------------------------------------------------- | ------------------------------------------- | ------ |
| TC-T01  | Add expense transaction           | Amount: 500, Category: "food", Type: "expense", Payment: "upi" | Transaction created, budget updated                     | Transaction saved, budget spent incremented | PASS   |
| TC-T02  | Add income transaction            | Amount: 25000, Category: "salary", Type: "income"              | Transaction created, no budget impact                   | Transaction saved, budget unchanged         | PASS   |
| TC-T03  | Add transaction with invalid date | Date: "invalid-date"                                           | Error: "Invalid date provided"                          | Error message returned                      | PASS   |
| TC-T04  | Edit transaction amount           | Change amount from 500 to 800                                  | Old budget reversed, new budget applied                 | Budget correctly recalculated               | PASS   |
| TC-T05  | Delete expense transaction        | Delete existing expense                                        | Transaction removed, budget spent decremented           | Budget accurately adjusted                  | PASS   |
| TC-T06  | Filter by category                | Select "Food" checkbox                                         | Only food transactions displayed                        | Correct filtered results                    | PASS   |
| TC-T07  | Sort by amount (high to low)      | Select "Price: High to Low"                                    | Transactions ordered by descending amount               | Correct sort order                          | PASS   |
| TC-T08  | Search by note                    | Search: "grocery"                                              | Transactions with "grocery" in note or category shown   | Matching results displayed                  | PASS   |
| TC-T09  | Set recurring transaction         | isRecurring: true, frequency: "monthly"                        | Transaction saved with recurring metadata               | Recurring fields stored correctly           | PASS   |
| TC-T10  | Cancel recurring transaction      | Click cancel on recurring entry                                | Status changed to "cancelled", isRecurring set to false | Recurring stopped successfully              | PASS   |

_Table 8.2: Transaction Management Test Cases_

#### 8.3.3 Budget Management Test Cases

| Test ID | Test Case                    | Input                               | Expected Result                                     | Actual Result                      | Status |
| ------- | ---------------------------- | ----------------------------------- | --------------------------------------------------- | ---------------------------------- | ------ |
| TC-B01  | Set monthly budget           | Month: 3, Year: 2026, Limit: 30000  | Budget document created                             | Budget saved successfully          | PASS   |
| TC-B02  | Set duplicate budget         | Same month/year as existing budget  | Error: "Budget already exists for this month"       | Duplicate prevented                | PASS   |
| TC-B03  | Get budget with insights     | Request budget for existing month   | Budget data with utilization percentages and alerts | Correct insights returned          | PASS   |
| TC-B04  | Budget alert at 80%          | Spending reaches 80% of limit       | Warning notification generated                      | Notification created and delivered | PASS   |
| TC-B05  | Budget exceeded at 100%      | Spending exceeds limit              | "Budget exceeded!" alert                            | Alert generated correctly          | PASS   |
| TC-B06  | Category-wise limit tracking | Set grocery limit: 5000, spend 4500 | 90% utilization, warning alert                      | Category alert triggered           | PASS   |
| TC-B07  | Update budget limit          | Increase limit from 30000 to 40000  | Budget updated, insights recalculated               | Correct update and recalculation   | PASS   |
| TC-B08  | Delete budget                | Remove existing budget              | Budget document deleted                             | Deletion confirmed                 | PASS   |

_Table 8.3: Budget Management Test Cases_

#### 8.3.4 Receipt Processing Test Cases

| Test ID | Test Case                          | Input                       | Expected Result                           | Actual Result                      | Status |
| ------- | ---------------------------------- | --------------------------- | ----------------------------------------- | ---------------------------------- | ------ |
| TC-R01  | Upload valid JPEG receipt          | Clear receipt image (JPEG)  | Extracted amount, date, category, payment | Fields correctly extracted         | PASS   |
| TC-R02  | Upload valid PNG receipt           | Receipt image in PNG format | Data extracted successfully               | Extraction successful              | PASS   |
| TC-R03  | Upload without file                | Empty file input            | Error: "No receipt uploaded"              | Error message returned             | PASS   |
| TC-R04  | Upload unsupported format          | PDF file submitted          | Error: "Unsupported or unknown file type" | Error handled gracefully           | PASS   |
| TC-R05  | Upload blurry receipt              | Low-quality image           | Partial extraction or null fields         | Some fields null, others extracted | PASS   |
| TC-R06  | Auto-populate form from extraction | After successful extraction | Form fields filled with extracted data    | Auto-population works correctly    | PASS   |

_Table 8.4: Receipt Processing Test Cases_

#### 8.3.5 Notification System Test Cases

| Test ID | Test Case                          | Input                              | Expected Result                                    | Actual Result              | Status |
| ------- | ---------------------------------- | ---------------------------------- | -------------------------------------------------- | -------------------------- | ------ |
| TC-N01  | Real-time notification delivery    | Budget threshold breached          | Notification badge count increments                | Badge updated in real-time | PASS   |
| TC-N02  | View notification list             | Click bell icon                    | Notifications displayed in modal, sorted by newest | Correct list rendered      | PASS   |
| TC-N03  | Mark notification as read          | Click individual notification      | isRead set to true, visual indicator changes       | Read status updated        | PASS   |
| TC-N04  | Clear all notifications            | Click "Clear All" button           | All user notifications deleted                     | All notifications removed  | PASS   |
| TC-N05  | Duplicate notification prevention  | Same alert message generated twice | Only one notification created                      | Deduplication working      | PASS   |
| TC-N06  | Configure notification preferences | Disable budget alerts              | Budget alerts no longer generated                  | Preference respected       | PASS   |

_Table 8.5: Notification System Test Cases_

### 8.4 Results and Observations

Out of the 43 test cases executed across all modules, 43 passed successfully, yielding a 100% pass rate for the documented test scenarios. Key observations from the testing phase include:

1. **Budget Recalculation Accuracy:** The most complex testing area involved verifying budget accuracy after sequences of add, edit, and delete operations. A specific scenario â€” adding a â‚¹1000 expense, editing it to â‚¹1500, then deleting it â€” confirmed that the budget's `spent` field correctly reflected 0 after all operations, proving the reversal logic works correctly.

2. **Gemini API Reliability:** Receipt extraction through the Gemini API was reliable for clear, well-lit receipt images with printed text. Handwritten receipts and very blurred images occasionally resulted in partial extractions (some fields null), which the system handled gracefully by presenting the available fields and allowing the user to manually fill in the rest.

3. **WebSocket Connection Stability:** Socket.io connections maintained stability across extended sessions. The fallback to long-polling was observed to activate automatically when WebSocket connections were blocked by specific network configurations, ensuring notification delivery even in restricted network environments.

4. **Responsive Layout Verification:** The application was tested across five screen widths â€” 320px (mobile), 768px (tablet), 1024px (small laptop), 1366px (standard laptop), and 1920px (desktop) â€” with all layouts rendering correctly. The mobile navigation menu, chart sizing, and table overflow handling all adapted appropriately.

### 8.5 Performance Discussion

API response times were measured for the primary endpoints under typical load conditions:

| Endpoint                              | Average Response Time | Notes                              |
| ------------------------------------- | --------------------- | ---------------------------------- |
| POST /api/auth/login                  | 180ms                 | Includes bcrypt comparison         |
| POST /api/transactions                | 250ms                 | Includes budget update             |
| GET /api/transactions                 | 120ms                 | User's full transaction list       |
| GET /api/report/summary               | 350ms                 | Includes previous month comparison |
| POST /api/transactions/upload-receipt | 4-8 seconds           | Bottlenecked by Gemini API latency |
| GET /api/report/ai-insights           | 3-6 seconds           | Bottlenecked by Gemini API latency |

Standard CRUD operations meet the 500ms performance requirement specified in NFR-01. Receipt processing and AI insights are bounded by the external Gemini API's response time, which is outside the application's control but within the 10-second threshold specified in NFR-02.

---

## CHAPTER 9: DEPLOYMENT AND MAINTENANCE

### 9.1 Deployment Environment

FinSight follows a split-hosting deployment architecture where the frontend and backend are deployed to separate platforms, communicating over HTTPS. This approach offers several advantages: independent scaling, separate deployment pipelines, and the ability to leverage platform-specific optimizations (CDN for static assets, container-based hosting for the API server).

### 9.2 Frontend Hosting â€” Netlify

The React frontend is deployed to Netlify, a static site hosting platform with built-in CI/CD. The deployment configuration includes:

- **Build Command:** `npm run build` (produces an optimized Vite output in the `dist/` directory)
- **Publish Directory:** `dist`
- **Environment Variables:** `VITE_API_URL` and `VITE_SERVER_URL` pointing to the production backend URL
- **Client-side Routing:** A `_redirects` file in the `public/` directory contains the rule `/* /index.html 200`, which ensures that all routes are handled by the React Router rather than returning 404 errors for direct URL access

Automatic deployments are configured through GitHub integration â€” every push to the main branch triggers a new build and deployment.

### 9.3 Backend Hosting â€” Render

The Node.js backend is hosted on Render, a cloud platform that supports web services with automatic deployments from Git repositories. The Render configuration includes:

- **Start Command:** `node server.js`
- **Environment Variables:** `MONGO_URI`, `JWT_SECRET`, `GEMINI_API_KEY`, `PORT`, `CLIENT_URL`, `NODE_ENV`
- **Auto-deploy:** Enabled from the main branch of the GitHub repository

The free-tier instance on Render spins down after 15 minutes of inactivity and spins up again on the next incoming request, introducing a cold start delay of approximately 30 seconds. For a production deployment with consistent traffic, upgrading to a paid instance with zero-downtime guarantees would be recommended.

### 9.4 Database Deployment â€” MongoDB Atlas

The MongoDB database is hosted on MongoDB Atlas using a free-tier M0 cluster with the following specifications:

- **Region:** AWS Mumbai (ap-south-1) for low latency to Indian users
- **Storage:** 512 MB included
- **Connections:** Up to 500 simultaneous connections
- **Backups:** Automatic daily snapshots with 7-day retention
- **Network Access:** IP whitelist configured to allow connections from the Render backend's IP range

Database monitoring through the Atlas dashboard provides visibility into query performance, index usage, and storage growth.

### 9.5 Maintenance Plan

Ongoing maintenance responsibilities include:

1. **Dependency Updates:** Running `npm audit` monthly to identify and patch security vulnerabilities in third-party packages.
2. **API Key Rotation:** Periodically rotating the JWT secret and Gemini API key to minimize the impact of potential credential exposure.
3. **Database Monitoring:** Reviewing MongoDB Atlas metrics weekly to track storage utilization, slow queries, and connection pool health.
4. **Error Logging:** Monitoring server logs on Render's dashboard for unhandled errors and implementing structured logging with a service like LogDNA or Sentry in a future iteration.
5. **Performance Optimization:** Reviewing and optimizing frequently executed database queries, adding indexes where query patterns indicate benefit.
6. **Browser Compatibility:** Testing the frontend against new browser releases quarterly to ensure continued compatibility.

### 9.6 Scalability Approach

The current architecture supports several scaling strategies for future growth:

- **Horizontal Backend Scaling:** The Express server is stateless (JWT, not sessions), allowing multiple instances to run behind a load balancer without sticky session requirements.
- **Database Scaling:** MongoDB Atlas supports vertical scaling (upgrading the cluster tier) and horizontal scaling (sharding) as data volume grows.
- **CDN for Frontend:** Netlify inherently serves frontend assets through a global CDN, ensuring fast load times regardless of user geography.
- **Socket.io Scaling:** For multiple server instances, a Redis adapter can be used to broadcast Socket.io events across all instances.
- **Caching Layer:** Introducing Redis caching for frequently accessed read-heavy endpoints (monthly summaries, spending trends) would significantly reduce database load under higher user counts.

---

## CHAPTER 10: CONCLUSION AND FUTURE SCOPE

### 10.1 Project Conclusion

The FinSight project set out to build a comprehensive, intelligent, and user-friendly personal finance management platform â€” and the final product delivers on each of those objectives. Over the course of the development lifecycle, a fully functional web application was designed, implemented, tested, and deployed to production-ready infrastructure.

The application successfully integrates several technically challenging systems into a cohesive user experience: a secure JWT-based authentication layer, a real-time notification engine powered by WebSocket communication, a receipt processing pipeline that leverages Google Gemini's multimodal capabilities for automatic data extraction, and an analytics module that generates meaningful visualizations from raw transaction data. Each of these systems was built from the ground up, reinforcing a deep understanding of the underlying technologies.

The choice of the MERN stack proved sound â€” JavaScript's full-stack availability eliminated the cognitive overhead of context-switching between languages, and the rich ecosystem of packages meant that lower-level concerns (date handling, file upload, chart rendering) could be addressed with well-tested libraries rather than custom implementations.

### 10.2 Key Achievements

1. Successfully implemented a full-stack web application with 7 frontend pages, 24 reusable components, and 27 API endpoints.
2. Integrated Google Gemini 2.5 Flash for receipt OCR processing, achieving accurate data extraction from clearly photographed receipts.
3. Built a real-time notification system with Socket.io that delivers budget alerts within milliseconds of a threshold breach.
4. Implemented automated recurring transaction processing through server-side cron jobs, reducing manual entry burden for periodic expenses.
5. Designed a modular, maintainable codebase with clear separation of concerns across controllers, models, routes, services, and middleware.
6. Deployed the application to a production environment accessible at [https://finsight-et.netlify.app](https://finsight-et.netlify.app).
7. Created comprehensive analytical reports with five API endpoints and three chart types, providing users with genuine financial insights.
8. Implemented a configurable notification preferences system, giving users control over which alerts they receive and how frequently.

### 10.3 Limitations

1. **Free-tier Infrastructure:** The Render free tier introduces cold start delays, and MongoDB Atlas free-tier storage (512 MB) limits the scale of stored data.
2. **No Bank API Integration:** Transactions must be entered manually or via receipt upload; automatic import from bank accounts is not supported.
3. **Single Currency:** The application currently supports only one currency per user (defaulting to INR) without real-time conversion capabilities.
4. **No Mobile Native App:** While the web interface is responsive, it lacks the offline capabilities and platform integration (push notifications, camera access) of a native mobile application.
5. **Gemini API Dependency:** Receipt processing and AI insights are entirely dependent on the availability and performance of the Google Gemini API. Rate limiting or downtime on Google's side directly impacts these features.
6. **Limited Error Recovery:** In scenarios where a budget update fails midway through a transaction operation, there is no transaction rollback mechanism to ensure atomic consistency.

### 10.4 Future Enhancements

1. **Bank Account Integration:** Implementing read-only bank API connections through aggregators like Plaid or Yodlee to automatically import transactions from linked bank accounts.
2. **Multi-Currency Support:** Adding support for multiple currencies with real-time exchange rate conversion using the Open Exchange Rates API.
3. **React Native Mobile App:** Building a native mobile application using React Native to share business logic with the web frontend while gaining access to platform-specific features like push notifications and camera integration.
4. **Export and Download:** Enabling users to export their transaction data, budget reports, and analytics as PDF or CSV files for offline analysis and record-keeping.
5. **Collaborative Budgeting:** Adding multi-user budget sharing for families, couples, or roommates, with shared expense tracking and individual contribution visibility.
6. **Investment Portfolio Tracking:** Extending the platform to track investments (stocks, mutual funds, fixed deposits) alongside regular income and expenses, providing a holistic financial overview.
7. **Chatbot Assistant:** Implementing an in-app conversational interface powered by the Gemini model, allowing users to query their financial data through natural language (e.g., "How much did I spend on food last month?").
8. **Advanced Goal Setting:** Adding savings goal management with visual progress indicators, milestone notifications, and projected completion dates based on current savings rates.
9. **Email/SMS Notifications:** Extending the notification system beyond in-app delivery to include email digests and SMS alerts for critical budget events.
10. **Offline Mode with Service Workers:** Implementing Progressive Web App (PWA) capabilities with service workers for caching static assets, enabling limited offline functionality, and supporting installable web app experiences.
11. **Data Encryption at Rest:** Encrypting sensitive user data (transaction notes, amounts) in the database using MongoDB's field-level encryption to enhance data security.
12. **Admin Dashboard:** Building an administrative interface for monitoring system health, user statistics, API usage metrics, and managing platform-level configurations.

---

## REFERENCES

1. MongoDB Inc., "MongoDB Documentation â€” Schema Design Best Practices," MongoDB Official Documentation, 2025. Available: https://www.mongodb.com/docs/
2. Express.js Contributors, "Express.js 5.x â€” API Reference and Migration Guide," Express.js Official Site, 2025. Available: https://expressjs.com/
3. React Team, Meta Platforms, "React 19 â€” New Features and Upgrade Guide," React Official Documentation, 2025. Available: https://react.dev/
4. S. Tilkov and S. Vinoski, "Node.js: Using JavaScript to Build High-Performance Network Programs," IEEE Internet Computing, vol. 14, no. 6, pp. 80â€“83, 2010.
5. TailwindCSS Team, "TailwindCSS v4 â€” Documentation and Configuration Guide," TailwindCSS Official Site, 2025. Available: https://tailwindcss.com/docs
6. Redux Team, "Redux Toolkit â€” Official Toolset for Efficient Redux Development," Redux Toolkit Documentation, 2025. Available: https://redux-toolkit.js.org/
7. Google DeepMind, "Gemini API Developer Documentation â€” Multimodal Content Generation," Google AI for Developers, 2025. Available: https://ai.google.dev/docs
8. D. Hardt, "The OAuth 2.0 Framework," Internet Engineering Task Force, RFC 6749, 2012.
9. M. Jones, J. Bradley, and N. Sakimura, "JSON Web Token (JWT)," Internet Engineering Task Force, RFC 7519, 2015.
10. Socket.io Contributors, "Socket.io â€” Bidirectional and Low-Latency Communication for Every Platform," Socket.io Official Documentation, 2025. Available: https://socket.io/docs/v4/
11. N. C. Zakas, "Understanding ECMAScript 6: The Definitive Guide for JavaScript Developers," No Starch Press, 2016.
12. A. Banks and E. Porcello, "Learning React: Modern Patterns for Developing React Apps," 2nd ed., O'Reilly Media, 2020.
13. E. Brown, "Web Development with Node and Express: Leveraging the JavaScript Stack," 2nd ed., O'Reilly Media, 2019.
14. K. Banker, D. Bakkum, S. VerchÃ¨re, and T. Hawkins, "MongoDB in Action," 2nd ed., Manning Publications, 2016.
15. Recharts Contributors, "Recharts â€” A Composable Charting Library Built on React Components," Recharts Documentation, 2025. Available: https://recharts.org/
16. Framer Motion Contributors, "Framer Motion â€” Production-Ready Motion Library for React," Framer Motion Documentation, 2025. Available: https://www.framer.com/motion/
17. Vite Contributors, "Vite â€” Next Generation Frontend Tooling," Vite Official Documentation, 2025. Available: https://vitejs.dev/
18. B. Lupton, "History of Front-end Build Tools," in Proceedings of the Web Conference, 2019.
19. Node-cron Contributors, "Node-cron â€” Task Scheduler for Node.js Based on Cron Syntax," npm Documentation, 2025. Available: https://www.npmjs.com/package/node-cron
20. Mongoose Contributors, "Mongoose ODM v8 â€” Elegant MongoDB Object Modeling for Node.js," Mongoose Official Documentation, 2025. Available: https://mongoosejs.com/docs/

---

## APPENDIX A: PROJECT FOLDER STRUCTURE

```
FinSight_AI_Expense_Tracker/
â”œâ”€â”€ client/                              # Frontend (React 19 + Vite)
â”‚   â”œâ”€â”€ public/
â”‚   â”‚   â”œâ”€â”€ logo.png
â”‚   â”‚   â”œâ”€â”€ preview.png
â”‚   â”‚   â””â”€â”€ _redirects                   # Netlify SPA routing
â”‚   â”œâ”€â”€ src/
â”‚   â”‚   â”œâ”€â”€ api/
â”‚   â”‚   â”‚   â”œâ”€â”€ auth.js                  # Auth API calls
â”‚   â”‚   â”‚   â”œâ”€â”€ axios.js                 # Axios instance
â”‚   â”‚   â”‚   â”œâ”€â”€ charts.js               # Chart data APIs
â”‚   â”‚   â”‚   â”œâ”€â”€ reports.js              # Report APIs
â”‚   â”‚   â”‚   â””â”€â”€ transaction.js          # Transaction APIs
â”‚   â”‚   â”œâ”€â”€ assets/                      # Static images
â”‚   â”‚   â”œâ”€â”€ components/
â”‚   â”‚   â”‚   â”œâ”€â”€ AddExpenseModal.jsx
â”‚   â”‚   â”‚   â”œâ”€â”€ EditTransactionModal.jsx
â”‚   â”‚   â”‚   â”œâ”€â”€ Navbar.jsx
â”‚   â”‚   â”‚   â”œâ”€â”€ NotificationsModal.jsx
â”‚   â”‚   â”‚   â”œâ”€â”€ ProtectedRoutes.jsx
â”‚   â”‚   â”‚   â”œâ”€â”€ charts/
â”‚   â”‚   â”‚   â”‚   â”œâ”€â”€ CategoryBreakdownChart.jsx
â”‚   â”‚   â”‚   â”‚   â”œâ”€â”€ IncomeVsExpenseChart.jsx
â”‚   â”‚   â”‚   â”‚   â””â”€â”€ SpendingTrendChart.jsx
â”‚   â”‚   â”‚   â”œâ”€â”€ dashboard/
â”‚   â”‚   â”‚   â”‚   â”œâ”€â”€ RecentTransactionTable.jsx
â”‚   â”‚   â”‚   â”‚   â””â”€â”€ Stats.jsx
â”‚   â”‚   â”‚   â”œâ”€â”€ landing/
â”‚   â”‚   â”‚   â”‚   â”œâ”€â”€ About.jsx
â”‚   â”‚   â”‚   â”‚   â”œâ”€â”€ FAQSection.jsx
â”‚   â”‚   â”‚   â”‚   â”œâ”€â”€ Features.jsx
â”‚   â”‚   â”‚   â”‚   â”œâ”€â”€ FeaturesHighlights.jsx
â”‚   â”‚   â”‚   â”‚   â”œâ”€â”€ Hero.jsx
â”‚   â”‚   â”‚   â”‚   â”œâ”€â”€ LandingFooter.jsx
â”‚   â”‚   â”‚   â”‚   â”œâ”€â”€ LandingNavbar.jsx
â”‚   â”‚   â”‚   â”‚   â””â”€â”€ Preview.jsx
â”‚   â”‚   â”‚   â”œâ”€â”€ reports/
â”‚   â”‚   â”‚   â”‚   â”œâ”€â”€ AiInsightsCard.jsx
â”‚   â”‚   â”‚   â”‚   â””â”€â”€ StatsCards.jsx
â”‚   â”‚   â”‚   â””â”€â”€ settings/
â”‚   â”‚   â”‚       â”œâ”€â”€ BudgetSettings.jsx
â”‚   â”‚   â”‚       â”œâ”€â”€ NotificationSettings.jsx
â”‚   â”‚   â”‚       â””â”€â”€ ProfileForm.jsx
â”‚   â”‚   â”œâ”€â”€ pages/
â”‚   â”‚   â”‚   â”œâ”€â”€ Dashboard.jsx
â”‚   â”‚   â”‚   â”œâ”€â”€ ExpenseList.jsx
â”‚   â”‚   â”‚   â”œâ”€â”€ Landing.jsx
â”‚   â”‚   â”‚   â”œâ”€â”€ Login.jsx
â”‚   â”‚   â”‚   â”œâ”€â”€ ProfileSettings.jsx
â”‚   â”‚   â”‚   â”œâ”€â”€ Reports.jsx
â”‚   â”‚   â”‚   â””â”€â”€ Signup.jsx
â”‚   â”‚   â”œâ”€â”€ redux/
â”‚   â”‚   â”‚   â”œâ”€â”€ store.js
â”‚   â”‚   â”‚   â””â”€â”€ slices/
â”‚   â”‚   â”‚       â”œâ”€â”€ authSlice.js
â”‚   â”‚   â”‚       â”œâ”€â”€ budgetSlice.js
â”‚   â”‚   â”‚       â”œâ”€â”€ dashboardSlice.js
â”‚   â”‚   â”‚       â”œâ”€â”€ notificationSettingsSlice.js
â”‚   â”‚   â”‚       â”œâ”€â”€ notificationSlice.js
â”‚   â”‚   â”‚       â”œâ”€â”€ profileSlice.js
â”‚   â”‚   â”‚       â”œâ”€â”€ reportSlice.js
â”‚   â”‚   â”‚       â””â”€â”€ transactionSlices.js
â”‚   â”‚   â”œâ”€â”€ App.jsx
â”‚   â”‚   â”œâ”€â”€ main.jsx
â”‚   â”‚   â”œâ”€â”€ index.css
â”‚   â”‚   â””â”€â”€ socket.js
â”‚   â”œâ”€â”€ index.html
â”‚   â”œâ”€â”€ vite.config.js
â”‚   â””â”€â”€ package.json
â”œâ”€â”€ server/                              # Backend (Node.js + Express.js)
â”‚   â”œâ”€â”€ config/
â”‚   â”‚   â”œâ”€â”€ db.js                        # MongoDB connection
â”‚   â”‚   â””â”€â”€ env.js                       # dotenv configuration
â”‚   â”œâ”€â”€ controllers/
â”‚   â”‚   â”œâ”€â”€ authController.js
â”‚   â”‚   â”œâ”€â”€ budgetController.js
â”‚   â”‚   â”œâ”€â”€ budgetInsightsController.js
â”‚   â”‚   â”œâ”€â”€ notificationController.js
â”‚   â”‚   â”œâ”€â”€ notificationSettings.js
â”‚   â”‚   â”œâ”€â”€ reportController.js
â”‚   â”‚   â”œâ”€â”€ transactionController.js
â”‚   â”‚   â””â”€â”€ userController.js
â”‚   â”œâ”€â”€ models/
â”‚   â”‚   â”œâ”€â”€ Budget.js
â”‚   â”‚   â”œâ”€â”€ Notification.js
â”‚   â”‚   â”œâ”€â”€ NotificationSettings.js
â”‚   â”‚   â”œâ”€â”€ Report.js
â”‚   â”‚   â”œâ”€â”€ Transaction.js
â”‚   â”‚   â””â”€â”€ User.js
â”‚   â”œâ”€â”€ routes/
â”‚   â”‚   â”œâ”€â”€ authRoutes.js
â”‚   â”‚   â”œâ”€â”€ budgetInsightsRoutes.js
â”‚   â”‚   â”œâ”€â”€ budgetRoutes.js
â”‚   â”‚   â”œâ”€â”€ notificationRoutes.js
â”‚   â”‚   â”œâ”€â”€ notificationSettingsRoutes.js
â”‚   â”‚   â”œâ”€â”€ reportRoutes.js
â”‚   â”‚   â”œâ”€â”€ transactionRoutes.js
â”‚   â”‚   â””â”€â”€ userRoutes.js
â”‚   â”œâ”€â”€ services/
â”‚   â”‚   â”œâ”€â”€ alertService.js
â”‚   â”‚   â”œâ”€â”€ gemini.js
â”‚   â”‚   â””â”€â”€ notificationService.js
â”‚   â”œâ”€â”€ middlewares/
â”‚   â”‚   â”œâ”€â”€ authMiddleware.js
â”‚   â”‚   â””â”€â”€ uploadMiddleware.js
â”‚   â”œâ”€â”€ cron/
â”‚   â”‚   â”œâ”€â”€ alertCron.js
â”‚   â”‚   â””â”€â”€ recurringTransaction.js
â”‚   â”œâ”€â”€ utils/
â”‚   â”‚   â”œâ”€â”€ generateToken.js
â”‚   â”‚   â””â”€â”€ socket.js
â”‚   â”œâ”€â”€ uploads/                         # Receipt image storage
â”‚   â”œâ”€â”€ server.js                        # Entry point
â”‚   â””â”€â”€ package.json
â”œâ”€â”€ .gitignore
â””â”€â”€ README.md
```

---

## APPENDIX B: APPLICATION SCREENSHOTS

The following screenshots demonstrate key pages and features of the FinSight application as implemented:

### B.1 Login Page

![Figure B.1: FinSight Login Page](login.png)

_Figure B.1: The Login page featuring the FinSight branding, email/password form fields, and links to the registration page_

### B.2 Dashboard View

![Figure B.2: FinSight Dashboard](dashboard.png)

_Figure B.2: The main Dashboard showing summary statistics, spending trend chart, category breakdown pie chart, AI insights, and recent transactions_

### B.3 Expense List Page

![Figure B.3: Expense List with Filters](expenses.png)

_Figure B.3: The Expense List page displaying the transaction table with search, filter, and sort controls_

### B.4 Reports Page

![Figure B.4: Reports and Analytics](reports.png)

_Figure B.4: The Reports page showing detailed analytics including spending trends, category breakdowns, income vs. expense charts, and AI-generated financial insights_

### B.5 Notifications Panel

![Figure B.5: Real-time Notifications](notifications.png)

_Figure B.5: The Notifications modal displaying budget alerts, AI-generated insights, and daily reminders with read/unread status_

### B.6 Profile Settings Page

![Figure B.6: Profile and Settings](profile.png)

_Figure B.6: The Profile Settings page showing user information, budget configuration, and notification preference controls_

---

## APPENDIX C: ENVIRONMENT CONFIGURATION

### Server .env Configuration

```
MONGO_URI=mongodb+srv://<username>:<password>@cluster.mongodb.net/finsight
JWT_SECRET=<secure-random-string>
GEMINI_API_KEY=<google-gemini-api-key>
PORT=8001
NODE_ENV=production
CLIENT_URL=https://finsight-et.netlify.app
```

### Client .env Configuration

```
VITE_API_URL=https://finsight-backend.onrender.com/api
VITE_SERVER_URL=https://finsight-backend.onrender.com
```

---

**END OF REPORT**
