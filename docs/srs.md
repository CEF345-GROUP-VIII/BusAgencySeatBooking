# Software Requirements Specification (SRS)

## Bus Agency Seat Booking and Parcel Management System

| Document field | Value |
|---|---|
| Document ID | SRS-BA-001 |
| Version | 0.1 |
| Status | First draft - for team review and validation |
| Prepared | 28 December 2026 |
| Project route | Buea-Douala, Cameroon |
| Prepared by | Project Analysis Team |
| Approval status | Not yet approved by the agency or project team |

> **Document status note:** This is a requirements baseline proposal, not an approved specification. Requirements, business rules, priorities and measurable quality targets must be reviewed with the project team and validated with the agency before design is frozen. Items identified as assumptions or open decisions must not be treated as confirmed agency policy.

---

# 1. Introduction

## 1.1 Purpose

This Software Requirements Specification defines the proposed capabilities and operating constraints of the Bus Agency Seat Booking and Parcel Management System. It provides a common description of what the system is expected to do, who will interact with it, the rules that govern important activities and the conditions under which it should operate.

The document is intended for the project team, including the Analysis, Design, Testing, Project Management and Documentation groups, and for agency representatives who may validate the requirements.

The specification is written to support design, implementation and testing. Each requirement has a unique identifier so that it can be traced into user stories, design artefacts and test cases.

## 1.2 Scope

The proposed system is intended to support a selected bus agency operating along the Buea-Douala route. Its primary areas are:

1. Passenger booking and seat allocation for scheduled departures.
2. Recording and tracking payments associated with passenger bookings.
3. Preparing passenger manifests and recording actual boarding.
4. Registering parcels and maintaining parcel identification and status information.
5. Recording parcel handovers and identifying the parties responsible at each recorded stage.
6. Recording parcel collection or delivery.
7. Managing operational complaints and supporting authorised management oversight.

The system is expected to improve the consistency and availability of operational records. It should support bookings received through the agency's observed channels, but this draft does not require the creation of a separate customer self-service booking platform.

The first release is scoped to the selected agency and the Buea-Douala service context. The exact directions, locations, departure patterns, bus arrangements and any additional routes must be confirmed with the agency.

## 1.3 Project background and problem statement

The preliminary investigation concerns a bus travel agency operating between Buea and Douala. The initial project brief identifies challenges involving overbooked or underbooked buses and lost parcels.

The final team questionnaires investigate passenger booking methods, seat allocation, booking confirmation, records, payments, departures, parcel registration, parcel identification, handover, complaints and customer experience. The completed responses suggest that multiple booking and record-keeping methods are in use, that seat availability may be checked in different ways, that booking-change practices vary, and that parcel responsibilities and handover methods are not consistently described by all respondents.

These findings suggest a need to investigate and potentially improve the consistency of passenger and parcel records, seat allocation, boarding reconciliation and parcel custody accountability. The causes and frequency of the reported problems have not been conclusively established by the small questionnaire returns.

The project therefore seeks to specify an information system that can support reliable passenger reservation management, seat allocation, payment recording, departure management and parcel handling while reflecting the agency's validated operational rules.

## 1.4 Objectives

The system and its requirements are intended to support the following objectives:

- Maintain a consistent record of passenger bookings and their associated departures.
- Make seat availability visible to authorised staff and prevent duplicate active seat allocations.
- Record payment information against the relevant booking.
- Support preparation of passenger manifests and recording of actual boarding.
- Maintain parcel registration details and unique parcel references.
- Record parcel status changes and custody transfers, including the parties involved and acknowledgement of handover.
- Support parcel search, collection and delivery confirmation.
- Support role-appropriate access and operational accountability.
- Provide a basis for improving the handling of operational complaints and management oversight.

## 1.5 Definitions and abbreviations

| Term | Definition |
|---|---|
| Agency | The selected bus agency operating in the Buea-Douala service context. |
| Departure | A scheduled bus trip with a route/direction, date, time, assigned bus and passenger capacity. |
| Booking | A passenger reservation associated with a particular scheduled departure. |
| Active booking | A booking that has not been cancelled or otherwise closed under an agency-approved policy. Exact statuses remain to be defined. |
| Seat allocation | The assignment of a seat on a particular bus departure to a passenger booking. |
| Manifest | The list of passengers booked for a particular departure, including relevant seat information. |
| Boarding record | A record showing whether a booked passenger actually boarded a departure. |
| Parcel | An item accepted by the agency for transportation to a recipient. |
| Parcel reference | A unique identifier assigned to a registered parcel. |
| Custody | Responsibility for a parcel while it is held or transported by a person or role. |
| Handover | A transfer of a parcel from one party to another, recorded with acknowledgement. |
| MoSCoW | Prioritisation method: Must have, Should have, Could have and Won't have this release. |
| FR | Functional requirement identifier. |
| NFR | Non-functional requirement identifier. |
| BR | Candidate business rule identifier. |
| XAF | Central African CFA franc. |

## 1.6 Requirement wording and traceability conventions

- **FR-xx** identifies a functional requirement.
- **NFR-xx** identifies a non-functional requirement or operating constraint.
- **BR-xx** identifies a business rule that governs agency operations.
- **US-xx** identifies a user story for the issue backlog.
- **UC-xx** identifies a use case.
- **D-xx** identifies an unresolved business or scope decision.

The phrase **“The system shall”** introduces a mandatory system behaviour in this draft. A requirement is considered acceptable only when it is sufficiently clear and testable.

Each requirement should be traced to its evidence source, business rule where applicable, user story, use case and eventual test case. Requirements should not be silently changed; revisions should be documented with an author and reason in version control.

---

# 2. Overall Description

## 2.1 Product perspective

The proposed product is an information system intended to support the agency's passenger and parcel operations. It is expected to provide a more consistent operational record than the mixture of paper, computer and phone/MoMo records reported in the staff questionnaire.

This specification describes required behaviour and constraints. It does not prescribe a programming language, database, hosting provider, framework, user-interface technology or network architecture. Those decisions belong to the design stage and must be consistent with the validated requirements and project constraints.

## 2.2 Product functions (summary)

At a high level, the system is expected to provide the following functions:

- Manage scheduled departures and their assigned bus capacity.
- Create, retrieve, amend and cancel passenger bookings.
- Display seat availability and assign seats.
- prevent duplicate active seat allocations for the same departure.
- Record payments and payment status.
- Generate passenger manifests and record boarding.
- Register parcels and assign unique parcel references.
- Record parcel information, status and movement history.
- Record parcel handovers and acknowledgement by the receiving party.
- Record parcel collection or delivery.
- Search booking and parcel records.
- Manage user authentication and role-based permissions.
- Record departure changes, delays and customer complaints.
- Provide authorised management summaries if this capability is approved for the release.

## 2.3 Stakeholders

A stakeholder is any person or group that affects or is affected by the system. Not every stakeholder must become a direct system user.

| Stakeholder | Main interest / concern | Possible system interaction |
|---|---|---|
| Owner | Operational oversight, accountability, revenue and service performance. | Review authorised records and, if approved, management summaries; oversee users and policies. |
| Manager | Day-to-day supervision, operational records and complaint resolution. | Review relevant records, assign responsibilities and monitor unresolved issues, subject to confirmed permissions. |
| Ticketing agent | Passenger registration, seat allocation, confirmations and payment recording. | Create and maintain bookings, allocate seats and record payments. |
| Parcel handling employee | Parcel reception, registration, identification, storage, handover and collection. | Register parcels, record status and custody events, and confirm collection. |
| Driver | Departure coordination and parcel custody during transport, where applicable. | View relevant departure information and acknowledge parcel transfers if assigned that responsibility. |
| Passenger | Correct booking, seat allocation and departure information. | Primarily interacts through agency staff in the proposed first release; direct customer access is not yet approved. |
| Parcel sender | Accurate parcel registration and evidence of acceptance. | Provides parcel information and receives proof of registration through the agency's approved process. |
| Parcel receiver | Reliable arrival information and correct parcel collection. | Receives notification and collects the parcel under the agency's approved procedure. |
| Development team | Deliver a system that meets the approved requirements. | Analyse, design, implement, test and document the system. |

The final owner/staff questionnaire identifies owner, manager, ticketing agent, driver, parcel handler and other roles. It also asks employees to identify the activities they perform, indicating that role titles and actual responsibilities may overlap. The permissions model must therefore be validated rather than assumed from job title alone.

## 2.4 User classes and characteristics

| User class | Expected tasks | Relevant considerations |
|---|---|---|
| Owner / manager | Oversight, reviewing operational records and handling escalated issues. | The exact reports and approval powers have not yet been established. |
| Ticketing agent | Booking, seat allocation, payment recording, booking changes and departure preparation. | Usability and speed are important because the work may take place at a busy agency counter. |
| Parcel handling employee | Parcel registration, identification, custody updates, handover and collection. | The process must allow the actual handing-over and receiving parties to be recorded, even when duties vary. |
| Driver | Relevant departure information and parcel custody events during the journey, where assigned. | The driver should only see and perform actions authorised by the confirmed process and role permissions. |
| Administrator / authorised user manager | Account and permission management. | Whether this is the owner, manager or another employee is to be confirmed. |

## 2.5 Operating environment

The system is intended for use in the selected agency's Buea-Douala operations. The precise devices, network conditions, electricity reliability, connectivity arrangements, number of concurrent users and operating locations have not yet been established.

These details must be collected before the architecture and deployment design are finalised. The system should not be assumed to have continuous internet connectivity or a particular mobile/desktop environment without evidence.

## 2.6 Constraints

1. The project is an academic CEF345 project and must follow the requirements-gathering and SRS deliverables specified in the Week 4 course blueprint.
2. The initial release is limited to the selected target agency and the agreed Buea-Douala service scope unless the project team approves a change.
3. Existing operations include paper-based and other record-keeping methods; the system must be based on the actual processes established during fieldwork.
4. The proposed system must preserve appropriate confidentiality of passenger, sender, receiver and payment information.
5. No specific technology stack or implementation architecture is prescribed by this SRS.
6. Agency policies concerning payment, cancellation, booking closure, parcel tariffs, recipient verification and handover acknowledgement must be obtained before related rules are finalised.

## 2.7 Assumptions and dependencies

The following are provisional assumptions or dependencies, not confirmed agency policies:

- The agency operates scheduled passenger departures between Buea and Douala; exact scheduling and route details require confirmation.
- Each departure has an assigned bus and a finite passenger capacity.
- Seat allocation is relevant to passenger bookings.
- The agency accepts parcels for transportation and needs to identify them through the journey.
- The agency can identify which employees or roles are authorised to perform operational actions.
- An approved parcel tariff will be available if automated fee calculation is included.
- The agency will define how unpaid or partially paid bookings, cancellations, refunds and booking cut-off times are handled.
- The agency will define what constitutes a valid parcel handover acknowledgement and valid proof of collection.
- The system's availability and recovery requirements depend on operating conditions and must be validated.

## 2.8 Evidence summary and limitations

The evidence used for this first draft consists of:

- **Merged_Questionnaires.pdf:** the final passenger questionnaire (pages 1-2) and owner/staff questionnaire (pages 3-5).
- **DATA Analysis.pdf:** a 33-page scan containing completed, handwritten questionnaire returns.
- **CEF345 Weeks 2 to 8.pdf:** Week 4, “Systems analysis and requirements”, which supplies the required analysis, requirements, user-story, MoSCoW, use-case and SRS structure.

The data-analysis scan appears to contain approximately 11 passenger returns and 4 staff returns; at least one staff return appears incomplete. These counts should be verified against the original forms before the team publishes a final sample description or quantitative results.

The completed responses provide exploratory evidence, not a representative statistical sample. Some forms appear to have responses in sections where eligibility or routing may be unclear, and some answers may not follow “tick one” instructions. Passenger question 2 uses nested time periods (for example, “in the past month” and “in the past 3 months”), which overlap. Therefore:

- Do not treat these responses as precise population percentages.
- Do not infer agency-wide frequency from a small number of returns.
- Treat comments and handwritten notes as leads for follow-up, not as confirmed policy.
- Validate important findings through interviews, observation and permitted document inspection.
- Keep direct observation, employee accounts, customer accounts, documentary evidence and unverified assumptions distinguishable in the analysis records.

## 2.9 Feasibility considerations

The CEF345 Week 4 material recommends an initial feasibility check covering technical, economic, operational and schedule feasibility. These have not yet been fully assessed for this project.

| Feasibility area | Current position | Work still required |
|---|---|---|
| Technical | Not yet established. | Confirm team skills, available tools, devices, connectivity and deployment constraints. |
| Economic | Not yet established. | Identify project budget, expected operating costs and any licensing or connectivity costs. |
| Operational | Requires further validation. | Confirm that staff can use the proposed process in a busy agency environment and that it improves rather than slows work. |
| Schedule | Must fit the CEF345 project timeline. | Confirm milestones, team capacity and implementation scope with Project Management. |

---

# 3. Functional Requirements

Functional requirements define what the system shall do. The following 21 requirements are proposed from the final questionnaires, the analysed responses and the established project scope.

**Priority legend:** M = Must have; S = Should have; C = Could have. Priorities are provisional and are explained in Section 6.

| ID | Requirement | Priority | Evidence / traceability note |
|---|---|---|---|
| **FR-01** | The system shall allow authorised staff to create and maintain scheduled departures, including route/direction, travel date, departure time, assigned bus and passenger capacity. | M | Departure and occupancy management; staff questionnaire Q11-Q15. Bus assignment and capacity details must be confirmed. |
| **FR-02** | The system shall allow authorised staff to create a passenger booking, recording the passenger's name, contact, departure, destination, booking date and booking status. | M | Passenger questionnaire Q4-Q7; staff questionnaire Q4-Q6. Confirm mandatory booking fields. |
| **FR-03** | The system shall display the seats available for a selected departure before a seat is assigned. | M | Passenger questionnaire Q5; staff questionnaire Q7-Q8. |
| **FR-04** | The system shall allow an authorised ticketing user to assign an available seat to a passenger booking and record the assigned seat number. | M | Passenger questionnaire Q5; staff questionnaire Q6-Q8. |
| **FR-05** | The system shall reject an attempt to assign a seat that is already reserved by another active booking for the same departure. | M | Passenger questionnaire Q7 includes duplicate-seat experience; staff questionnaire Q20 includes “two passengers, one seat”. |
| **FR-06** | The system shall generate a unique booking reference and a confirmation record containing the passenger, departure and seat details, where a seat has been assigned. | M | Passenger questionnaire Q6; staff questionnaire Q9. The confirmation channel remains an agency policy decision. |
| **FR-07** | The system shall allow authorised staff to record payments against a booking, including the amount, payment method, date/time and payment status. | M | Staff questionnaire Q5-Q6; passenger questionnaire Q7 and Q14. Payment policies require confirmation. |
| **FR-08** | The system shall allow authorised staff to amend or cancel a booking while retaining its previous details and releasing its seat when cancellation is approved. | M | Staff questionnaire Q10 indicates different change/cancellation practices. Approval and refund policy remain open. |
| **FR-09** | The system shall generate a passenger manifest for a scheduled departure, showing the active passenger bookings and assigned seats. | M | Staff questionnaire Q11; responses refer to passenger lists and tickets. |
| **FR-10** | The system shall allow authorised staff to record which booked passengers actually board and display the totals booked, boarded and not recorded as boarded. | S | Staff questionnaire Q11-Q12; actual boarding comparison is not reported as consistent. |
| **FR-11** | The system shall allow authorised staff to register a parcel, recording sender and receiver details, destination, description, weight, date/time received and assessed transportation fee. | M | Staff questionnaire Q17; passenger questionnaire Q10-Q11. Confirm mandatory fields. |
| **FR-12** | The system shall assign a unique parcel reference to each registered parcel and include that reference on the parcel's customer receipt or proof of registration. | M | Staff questionnaire Q17-Q19; passenger questionnaire Q11. |
| **FR-13** | The system shall record each parcel handover, identifying the parcel reference, handing-over party, receiving party, date/time and acknowledgement of receipt. | M | Staff questionnaire Q16 and Q19. The actual role sequence must be established through fieldwork. |
| **FR-14** | The system shall maintain the current status and recorded movement history of each parcel, including its receipt, dispatch, arrival and collection stages. | M | Passenger questionnaire Q10-Q12; staff questionnaire Q18-Q19. Confirm the agency's actual status stages. |
| **FR-15** | The system shall record parcel collection or delivery, including the person receiving it, date/time and the agency-approved confirmation method. | M | Passenger questionnaire Q10 and Q12; staff questionnaire Q16 and Q19. |
| **FR-16** | The system shall allow authorised staff to search for bookings and parcels using their reference numbers and other approved identifying details. | M | Customer reports of missing bookings and difficulty finding parcels; staff questionnaire Q18-Q19. |
| **FR-17** | The system shall restrict system functions and records according to authenticated user roles and assigned permissions. | M | Staff questionnaire Q1-Q3 and Q22-Q23; actual role/permission relationships require validation. |
| **FR-18** | The system shall allow authorised staff to record a departure change or delay and identify the affected passenger bookings for communication. | S | Passenger questionnaire Q9; staff questionnaire Q14-Q15. |
| **FR-19** | The system shall calculate parcel transportation fees using an agency-approved weight-based tariff. | S | Staff questionnaire Q17 records weight and fee; the initial project rule states that parcel fee is weight-based. Exact tariff is unknown. |
| **FR-20** | The system shall allow authorised staff to record customer complaints, link them to a booking, departure or parcel where applicable, assign responsibility and update their resolution status. | S | Staff questionnaire Q20-Q23; passenger questionnaire Q9-Q10. |
| **FR-21** | The system shall provide authorised management users with summaries of bookings, payment records, passenger occupancy, parcel statuses and unresolved complaints. | C | Potential management oversight requirement; management reporting needs have not yet been confirmed. |

## 3.1 Functional requirement clarification

The following distinctions are important during design and testing:

- FR-03 displays availability; FR-04 performs seat assignment; FR-05 prevents duplicate active assignment. They must not be treated as one vague “manage seats” requirement.
- FR-07 records payment information. It does not require direct integration with a Mobile Money provider.
- FR-10 records actual boarding. A booking alone must not be treated as proof that the passenger travelled.
- FR-13 records a custody transfer only when the receiving party acknowledges it. The system must not assume that a parcel handler always hands to a driver or that a driver always hands to a parcel handler.
- FR-14 maintains movement/status history. Its final status vocabulary must match the agency's actual process.
- FR-18 requires recording affected passengers and communication evidence. Automatic SMS or WhatsApp integration is not included unless separately approved.
- FR-19 depends on an approved tariff. The system must not invent the agency's weight bands or fee rates.

---

# 4. Non-Functional Requirements

Non-functional requirements define how well the system must operate or the limits under which it must operate. The targets below are draft, measurable acceptance targets. The agency and project team must confirm them before the SRS is approved.

| ID | Requirement | Category | Proposed verification method | Validation note |
|---|---|---|---|---|
| **NFR-01** | A trained employee shall be able to complete a standard passenger booking in no more than **90 seconds** under agreed normal operating conditions. | Usability | Time representative users completing a standard booking in acceptance testing. | Proposed target; validate against the current counter process and expected required fields. |
| **NFR-02** | Searching for a booking or parcel shall return its result within **3 seconds** under the agreed normal network conditions and expected user load. | Performance | Measure response time across a defined search test set. | Proposed target; operating conditions and expected load must be agreed. |
| **NFR-03** | The system shall require users to authenticate before accessing operational records or performing protected actions. | Security | Attempt access without an authenticated session and verify that access is denied. | Core security requirement. |
| **NFR-04** | The system shall restrict each user to the functions and records permitted by their assigned role. | Access control | Test the approved permission matrix for each role. | Depends on validation of staff roles and duties. |
| **NFR-05** | The system shall retain an audit record of booking, payment, parcel-status and handover changes, including the user and date/time of each action. | Auditability | Create, modify and cancel records; inspect the associated history. | Essential to operational accountability. Confirm retention period. |
| **NFR-06** | The system shall preserve seat-allocation consistency when two or more users attempt to reserve the same seat concurrently. | Data integrity | Run simultaneous booking attempts for one seat and verify that no more than one active allocation succeeds. | Essential to preventing duplicate allocation. |
| **NFR-07** | Monetary amounts shall be stored and displayed in XAF, without decimal fractions. | Data constraint | Enter and display representative booking payments and parcel fees. | Confirm currency and amount-format policy with the agency. |
| **NFR-08** | The system shall create at least one complete data backup every 24 hours and support restoration from the latest successful backup. | Reliability / recovery | Inspect backup records and perform a restoration test. | Proposed target; confirm hosting, storage and recovery expectations. |

## 4.1 Quality requirement notes

The booking time, search time and backup interval are proposed thresholds, not measurements from the questionnaires. They should not be presented as agency-stated targets until validated.

The system must be easy enough for busy staff to use without making routine booking and parcel registration slower than the existing procedure. The 90-second test should therefore use a representative, agreed booking scenario.

---

# 5. Use Case Diagram and Use Case Descriptions

## 5.1 Actors

Candidate actors for the use case model are:

- Owner / manager.
- Ticketing agent.
- Parcel handling employee.
- Driver.
- Passenger (external stakeholder; direct system access is not yet approved).
- Parcel sender / receiver (external stakeholders; direct system access is not yet approved).
- System administrator, if the agency assigns this responsibility separately.

The actor model should reflect actual permissions. Job titles alone must not be used to infer that every employee in a role performs all associated activities.

## 5.2 Use case diagram placeholder

**Design-team deliverable:** Create the UML use case diagram in `docs/diagrams/usecases.drawio.svg`, with the system boundary labelled “Bus Agency Seat Booking and Parcel Management System”. Place actors outside the boundary and verb-based use cases inside it.

Candidate use cases include:

- Log in.
- Manage scheduled departures.
- Register passenger booking.
- View seat availability.
- Assign passenger seat.
- Record payment.
- Amend or cancel booking.
- Generate passenger manifest.
- Record passenger boarding.
- Register parcel.
- Record parcel handover.
- View parcel status and history.
- Confirm parcel collection or delivery.
- Record and manage complaint.
- View management summaries.
- Manage users and permissions.

The designer should use `<<include>>` only for behaviour that always occurs as part of another use case, and `<<extend>>` only for conditional behaviour. Do not add relationships merely to make the diagram look complete; each relationship must reflect a mandatory or conditional process rule.

## 5.3 UC-01 - Register and confirm passenger booking

| Field | Description |
|---|---|
| Use case ID | UC-01 |
| Primary actor | Ticketing agent |
| Supporting actor | Passenger |
| Goal | Record a passenger reservation and provide confirmation. |
| Preconditions | The employee is authenticated and the scheduled departure exists. |
| Trigger | A passenger requests a reservation. |
| Requirements covered | FR-01, FR-02, FR-03, FR-04, FR-05, FR-06, FR-07 |

### Main flow

1. The ticketing agent opens the booking function.
2. The agent selects the required route and departure.
3. The system displays the available seats.
4. The agent enters the passenger's required details.
5. The agent assigns an available seat.
6. The system verifies that the seat has not already been reserved.
7. The agent records payment information according to agency policy.
8. The agent confirms the booking.
9. The system saves the booking and generates a reference and confirmation record.

### Alternative and exception flows

- **A1 - No available seat:** If no seat is available, the system informs the agent and prevents confirmation of that seat.
- **A2 - Seat allocated by another user:** If another employee has already reserved the selected seat, the system rejects the duplicate allocation and displays the updated availability.
- **A3 - Missing required information:** If required passenger information is missing, the system identifies the missing fields and prevents an invalid confirmed booking.
- **A4 - Payment incomplete:** If payment has not been made or is incomplete, the system applies the agency-approved booking policy. This policy has not yet been established and must be resolved under D-01 and D-05.

### Postconditions

- The booking is stored with a unique reference.
- The assigned seat is reflected in availability.
- Payment information is recorded where applicable.
- A confirmation record is available according to the booking status and agency policy.

## 5.4 UC-02 - Record passenger boarding

| Field | Description |
|---|---|
| Use case ID | UC-02 |
| Primary actor | Ticketing agent or authorised departure employee |
| Supporting actor | Driver |
| Goal | Record passengers who actually board a scheduled departure. |
| Preconditions | A scheduled departure exists and its passenger manifest is available. |
| Trigger | Boarding begins. |
| Requirements covered | FR-01, FR-09, FR-10 |

### Main flow

1. The employee selects the scheduled departure.
2. The system displays its passenger manifest.
3. The employee identifies a passenger using the agency-approved checking method.
4. The employee records that the passenger has boarded.
5. The system updates the passenger's boarding status.
6. The system updates the boarded and remaining passenger totals.
7. When boarding closes, the employee reviews the actual boarding summary.

### Alternative and exception flows

- **A1 - Passenger not on manifest:** If a passenger cannot be found on the manifest, the employee handles the case according to agency policy rather than creating an unverified boarding record.
- **A2 - Cancelled booking:** If a booking has been cancelled, the system does not treat it as an active reservation for boarding reconciliation.
- **A3 - Duplicate boarding entry:** If an employee attempts to mark the same passenger as boarded twice, the system prevents duplicate boarding records.
- **A4 - Manual count differs:** If the physical passenger count differs from the system's recorded boarding count, the employee can review and correct the record only through an authorised, auditable process. The exact discrepancy policy requires validation.

### Postconditions

- The actual boarded passenger count is available.
- The system retains boarding status for each booking.
- The departure occupancy record reflects the passengers actually recorded as boarded.

## 5.5 UC-03 - Register parcel and manage parcel handover

| Field | Description |
|---|---|
| Use case ID | UC-03 |
| Primary actors | Employee receiving the parcel; employee or driver receiving a handover |
| Supporting actors | Sender or recipient |
| Goal | Register a parcel and maintain a record of its custody until collection or delivery. |
| Preconditions | The employee is authenticated and the agency is accepting parcels for the relevant destination. |
| Trigger | A customer presents a parcel for transportation. |
| Requirements covered | FR-11, FR-12, FR-13, FR-14, FR-15, FR-16 and FR-19 |

### Main flow

1. The receiving employee opens parcel registration.
2. The employee enters sender, recipient and destination details.
3. The employee enters the parcel description and weight.
4. The system calculates or records the approved fee.
5. The system assigns a unique parcel reference.
6. The employee confirms acceptance of the parcel.
7. The system records the parcel's initial status and the employee who accepted it.
8. When the parcel changes custody, the handing-over party initiates a handover record.
9. The receiving party confirms acceptance.
10. The system records both parties, parcel reference and date/time.
11. The parcel status and current custody are updated.
12. At the destination, the next receiving party confirms the parcel's arrival or handover, where such a handover occurs.
13. The recipient is informed according to the agency's approved notification procedure.
14. The receiving employee confirms collection or delivery using the agency-approved procedure.
15. The system records the final collection or delivery confirmation.

### Alternative and exception flows

- **A1 - Incomplete parcel details:** If sender, receiver or destination details are incomplete, registration cannot be completed as an accepted parcel.
- **A2 - Handover not acknowledged:** If the receiving party does not acknowledge a handover, the system does not treat the custody transfer as confirmed.
- **A3 - Parcel exception:** If a parcel is missing, damaged or delayed, an authorised employee records an exception against its parcel reference.
- **A4 - Recipient unavailable:** If the intended recipient cannot collect the parcel, the system leaves it awaiting collection until the agency's policy permits another action.
- **A5 - Authorised delegate:** If someone other than the named recipient collects the parcel, the agency's authorised-delegate policy must be applied. That policy remains unresolved.

### Postconditions

- The parcel has a unique reference.
- The parcel's registration information is available.
- Every confirmed handover has a record of the parties involved.
- The current parcel status and recorded custody history are accessible.
- Collection or delivery is recorded when confirmed.

## 5.6 Parcel custody principle

The system must record the actual handing-over and receiving parties at every transfer. It must not hard-code an assumed chain such as parcel handler -> driver -> parcel handler unless that sequence is confirmed by the agency.

For each handover event, the requirements team must establish:

1. Who physically hands over the parcel?
2. Who receives and accepts it?
3. Which parcel reference is involved?
4. When and where does the transfer occur?
5. What acknowledgement confirms acceptance?
6. Who becomes responsible after the acknowledged transfer?
7. What record exists if a handover is disputed or not acknowledged?

The proposed custody model is event-based: the current custodian is the party associated with the latest acknowledged handover. This is a candidate rule that must be validated against actual agency practice.

---

# 6. Priorities (MoSCoW)

MoSCoW priorities express release importance, not technical difficulty. The following priorities are proposed from the current evidence and project scope.

| Priority | Requirements | Rationale |
|---|---|---|
| **Must have** | FR-01 to FR-09; FR-11 to FR-17 | These provide the core passenger booking, seat integrity, payment recording, departure manifest, parcel registration, identification, custody, status, collection/search and access-control capabilities. Without these, the system would not adequately address the main project concerns. |
| **Should have** | FR-10, FR-18, FR-19, FR-20 | Boarding reconciliation, departure communication support, automated fee calculation and complaint management are important but may initially be supported through a controlled manual procedure if necessary. |
| **Could have** | FR-21 | Management summaries are potentially useful, but the manager's actual reporting requirements have not been confirmed. |
| **Won't have this release** | Direct Mobile Money payment processing; live GPS parcel tracking; predictive occupancy analytics; additional routes beyond the agreed scope; a separate customer self-service booking platform; automatic SMS/WhatsApp gateway integration | These capabilities have not been established as necessary by the current investigation and would expand scope. They may be reconsidered after validation. |

### 6.1 Scope clarifications

- Recording a Mobile Money payment is within FR-07 when staff receive such a payment. Direct integration with a Mobile Money provider to initiate or verify transactions is outside the first release.
- Bookings received through counter, phone, WhatsApp, online or through another person should be recordable by authorised staff. Building a customer-facing self-service portal is not currently included.
- Departure and parcel notifications may be recorded and supported by staff; automatic messaging integration is not included unless separately approved.
- The exact route and direction coverage must be confirmed. This draft does not authorise adding routes beyond the agreed project scope.

### 6.2 Non-functional requirement priority

NFR-03, NFR-04, NFR-05 and NFR-06 are foundational constraints for a usable operational system and should be treated as release-critical. The numerical targets in NFR-01, NFR-02 and NFR-08 and the amount format in NFR-07 remain subject to validation with the agency and the technical team.

---

# 7. Out of Scope

The following items are excluded from the current release unless the project team and agency approve a formal scope change:

1. Direct initiation, collection or verification of Mobile Money payments through a payment-provider API. The system may record payments received through Mobile Money.
2. Live GPS tracking of buses or parcels.
3. Predictive analytics for passenger demand, underbooking or revenue optimisation.
4. A customer-facing self-service web or mobile booking platform.
5. Automatic SMS or WhatsApp gateway integration.
6. Expansion to routes other than the agreed Buea-Douala service scope.
7. Payroll, human-resources management, vehicle maintenance and unrelated agency administration.
8. Automated refund processing before the agency's refund policy is established.

The out-of-scope list protects the project from adding features that have not been justified by the investigation. Items may be reconsidered in a later release if new evidence supports them.

---

# 8. User Stories and Acceptance Criteria

The CEF345 Week 4 blueprint requires every Must and Should requirement to be represented as a GitHub issue written as a user story, with at least two Given/When/Then acceptance criteria. The following stories cover FR-01 to FR-20. FR-21 is Could-have and is not required for the initial Must/Should issue set.

## 8.1 Must-have stories

### US-01 - Manage scheduled departures (FR-01)

**User story:** As an authorised scheduling employee, I want to create and maintain bus departures so that passenger bookings are associated with the correct trip.

- **CA-01:** Given an authorised employee has valid departure information, when the employee saves a new departure, then the system stores and displays that departure.
- **CA-02:** Given a departure exists, when an authorised employee opens it, then the system displays its route, date, time, assigned bus and passenger capacity.

### US-02 - Register passenger booking (FR-02)

**User story:** As a ticketing agent, I want to record passenger bookings so that every reservation is documented.

- **CA-01:** Given all required booking information has been entered, when the agent saves the booking, then the system creates a booking record with a unique reference.
- **CA-02:** Given required booking information is missing, when the agent attempts to save, then the system identifies the missing information and does not create an incomplete confirmed booking.

### US-03 - Check seat availability (FR-03)

**User story:** As a ticketing agent, I want to see the available seats for a selected departure so that I can allocate seats correctly.

- **CA-01:** Given a departure has existing bookings, when the agent views seat availability, then the system displays seats that are available and those already reserved.
- **CA-02:** Given the agent selects a different departure, when its availability is opened, then the system displays the seats belonging to that departure's bus.

### US-04 - Assign passenger seat (FR-04)

**User story:** As a ticketing agent, I want to assign an available seat to a passenger so that the passenger has a recorded allocation.

- **CA-01:** Given a seat is available for the selected departure, when the agent assigns it to a booking, then the system records the seat number against that booking.
- **CA-02:** Given a seat is assigned successfully, when availability is viewed again, then that seat is no longer displayed as available for the same departure.

### US-05 - Prevent duplicate seat assignment (FR-05)

**User story:** As an agency employee, I want the system to prevent duplicate seat allocations so that two confirmed bookings cannot occupy the same seat on one departure.

- **CA-01:** Given a seat is already reserved for a departure, when another booking attempts to reserve it, then the system rejects the second allocation.
- **CA-02:** Given two employees attempt to confirm the same seat at nearly the same time, when their requests are processed, then no more than one request succeeds.

### US-06 - Issue booking confirmation (FR-06)

**User story:** As a passenger, I want to receive a clear booking confirmation so that I can verify my reservation.

- **CA-01:** Given a booking has been confirmed, when the confirmation is generated, then it contains the booking reference, passenger details, departure details and assigned seat where applicable.
- **CA-02:** Given a booking has not yet been confirmed, when an employee views or prints its record, then the system does not present it as a confirmed reservation.

### US-07 - Record passenger payments (FR-07)

**User story:** As a ticketing agent, I want to record payments against passenger bookings so that the agency has an accurate payment history.

- **CA-01:** Given a booking exists, when an authorised agent records a payment, then the system links the amount, method and transaction date/time to that booking.
- **CA-02:** Given a payment has been recorded, when the booking is viewed, then its payment information reflects the recorded transaction and applicable payment status.

### US-08 - Manage booking changes and cancellations (FR-08)

**User story:** As a ticketing agent, I want to update or cancel bookings so that the agency's records reflect the current reservation.

- **CA-01:** Given a booking is amended, when the amendment is saved, then the system retains the previous information in its change history.
- **CA-02:** Given a booking cancellation is approved, when the cancellation is completed, then the booking status changes and its seat is made available according to the agency's policy.

### US-09 - Generate passenger manifest (FR-09)

**User story:** As an employee responsible for departure preparation, I want to generate a passenger list so that I can identify the passengers booked for a particular trip.

- **CA-01:** Given a scheduled departure has bookings, when an authorised employee requests its manifest, then the system displays the relevant passenger and seat information.
- **CA-02:** Given a passenger booking is cancelled before the manifest is generated, when the manifest is displayed, then the cancelled booking is not shown as an active reservation.

### US-10 - Register parcel (FR-11)

**User story:** As a parcel handling employee, I want to register received parcels so that the agency can identify and account for them.

- **CA-01:** Given the required sender, recipient and destination details are provided, when the employee registers a parcel, then the system creates a parcel record.
- **CA-02:** Given required parcel registration information is missing, when registration is attempted, then the system identifies the missing information and does not mark the parcel as fully registered.

### US-11 - Assign parcel reference (FR-12)

**User story:** As a parcel handling employee, I want each registered parcel to have a unique reference so that it can be identified and located.

- **CA-01:** Given a parcel is successfully registered, when the system saves it, then it assigns a reference that does not identify another parcel.
- **CA-02:** Given a parcel reference has been assigned, when a receipt or proof of registration is generated, then the reference appears on that document.

### US-12 - Record parcel handover (FR-13)

**User story:** As an employee handing over a parcel, I want to record who receives it so that responsibility can be traced.

- **CA-01:** Given a parcel is ready for handover, when the receiving party acknowledges receipt, then the system records the parcel reference, both parties and the date/time.
- **CA-02:** Given a handover has not been acknowledged, when the system displays parcel custody, then it does not show the receiving party as a confirmed custodian.

### US-13 - Track parcel status (FR-14)

**User story:** As an authorised employee, I want to view a parcel's current status and recorded movements so that I can establish where it is in the transportation process.

- **CA-01:** Given a parcel has a recorded status change, when its record is opened, then the system displays the current status.
- **CA-02:** Given a parcel has passed through several acknowledged handovers, when its history is viewed, then the system displays the recorded sequence of movements.

### US-14 - Confirm parcel collection or delivery (FR-15)

**User story:** As a parcel handling employee, I want to record when a parcel is collected or delivered so that the agency can confirm that it has reached its recipient.

- **CA-01:** Given a parcel is ready for collection, when the required recipient confirmation is completed, then the system records who collected it and when.
- **CA-02:** Given collection has been confirmed, when the parcel is viewed, then its current status shows that it has been collected or delivered.

### US-15 - Search operational records (FR-16)

**User story:** As an authorised employee, I want to search booking and parcel records so that I can retrieve information when attending to customers.

- **CA-01:** Given a valid booking reference is entered, when the employee searches for it, then the matching booking is displayed.
- **CA-02:** Given a valid parcel reference is entered, when the employee searches for it, then the corresponding parcel and its current status are displayed.

### US-16 - Restrict access according to user roles (FR-17)

**User story:** As an agency administrator, I want to assign user roles and permissions so that employees can access only authorised functions.

- **CA-01:** Given a valid user account is assigned a role, when the user logs in, then the system provides the functions permitted for that role.
- **CA-02:** Given a user attempts to access a restricted function, when permission is checked, then the system denies the action.

## 8.2 Should-have stories

### US-20 - Reconcile actual passenger boarding (FR-10)

**User story:** As an authorised departure employee, I want to record which booked passengers actually board so that the agency can compare booked passengers with actual occupancy.

- **CA-01:** Given a departure has an active passenger manifest, when an authorised employee records that a passenger has boarded, then the system updates that passenger's boarding status and the departure's boarded total.
- **CA-02:** Given boarding has been recorded for a departure, when the employee views its boarding summary, then the system displays the number booked, the number recorded as boarded and the number not recorded as boarded.

### US-17 - Communicate departure changes (FR-18)

**User story:** As a ticketing employee, I want to identify affected passengers when a departure changes or is delayed so that they can be informed.

- **CA-01:** Given a departure has been changed, when the employee records the change, then the system identifies the bookings associated with that departure.
- **CA-02:** Given affected passengers have been identified, when the employee records that they have been notified, then the system retains the notification method and date/time.

### US-18 - Apply weight-based parcel fees (FR-19)

**User story:** As a parcel handling employee, I want the transportation fee calculated using the approved weight tariff so that charges are applied consistently.

- **CA-01:** Given an approved weight tariff is configured, when a parcel's weight is entered, then the system calculates the applicable charge.
- **CA-02:** Given an authorised administrator changes the tariff, when a subsequent parcel is registered, then the calculation uses the updated tariff.

### US-19 - Manage customer complaints (FR-20)

**User story:** As a responsible agency employee, I want to record and track customer complaints so that they can be followed up and resolved.

- **CA-01:** Given a complaint is received, when an authorised employee records it, then the system stores its details and links it to the relevant booking, departure or parcel where applicable.
- **CA-02:** Given a complaint is assigned to a responsible employee or role, when its status is updated, then the system retains the assigned responsibility and resolution history.

---

# 9. Candidate Business Rules

Business rules define agency policies and operational restrictions. They are distinct from system functions: requirements describe what the software does to enforce or support the rules.

The rules below are candidates for validation. A strong candidate still requires confirmation from the agency unless explicitly established by an approved policy.

| ID | Candidate business rule | Validation status / clarification needed |
|---|---|---|
| **BR-01** | A seat may be assigned to no more than one active passenger booking for the same scheduled departure. | Strong candidate; essential to preventing duplicate allocation. Confirm meaning of “active”. |
| **BR-02** | Every passenger booking must be associated with a specific scheduled departure. | Proposed foundational rule. Confirm whether bookings may be moved between departures. |
| **BR-03** | Seat availability must be calculated from active bookings for the particular departure and assigned bus. | Confirm how temporary, unpaid or pending reservations are treated. |
| **BR-04** | When a booking is cancelled, its seat must become available again once cancellation is approved. | Confirm cancellation authority and timing. |
| **BR-05** | Booking changes and cancellations must be recorded rather than silently overwriting previous booking information. | Supported by staff responses describing different booking-change practices. Confirm required history details. |
| **BR-06** | Passenger bookings for a departure must close at an agency-approved cut-off time. | Exact cut-off and exception policy remain unverified. |
| **BR-07** | A payment record must be linked to the relevant booking and record the amount and method received. | Confirm partial payments, payment confirmation and refund policy. |
| **BR-08** | Actual passenger occupancy must be based on passengers recorded as having boarded, not simply the number of bookings. | Candidate; validate boarding process and discrepancy handling. |
| **BR-09** | Each accepted parcel must have a unique reference that distinguishes it from other parcels. | Strong candidate; supports parcel identification and search. |
| **BR-10** | A parcel record must identify its sender, receiver and destination and include the information required by the agency to identify and transport it. | Exact mandatory fields to be approved. |
| **BR-11** | A parcel handover must be recorded between the parties involved, with acknowledgement that the receiving party accepted the parcel. | Core candidate rule; exact roles and acknowledgement procedure must be discovered. |
| **BR-12** | A parcel's current custodian must be identifiable from its latest acknowledged handover. | Candidate accountability rule; validate whether the agency accepts this custody model. |
| **BR-13** | A parcel must not be marked as collected or delivered until the agency's required confirmation procedure has been completed. | Confirm recipient identification and authorised-delegate procedure. |
| **BR-14** | Parcel transportation fees must follow an agency-approved tariff based on recorded weight. | The project brief states weight-based parcel fees; exact bands and rates are unknown. |
| **BR-15** | A complaint must be assigned to an employee or role responsible for follow-up. | Candidate; staff responses indicate that responsibility may overlap or be unclear. |

## 9.1 Critical parcel custody rule

BR-11 and BR-12 are central to parcel accountability. The questionnaires show that different roles may receive parcels or give them to recipients, and the methods used to check handovers vary. They do not establish one universal chain of custody.

Therefore, the system must record the actual handing-over party and receiving party for each transfer. It must not assume a fixed sequence such as parcel handler -> driver -> parcel handler. The exact stages, role titles and responsibility boundaries must be established through interviews, observation and permitted document inspection.

---

# 10. Open Decisions and Requirements Validation

These decisions must be resolved before the relevant requirements and business rules are frozen in the SRS.

| ID | Decision / question | Why it matters | Related items |
|---|---|---|---|
| **D-01** | Does an unpaid booking reserve a seat? | Determines when a seat becomes unavailable to other customers. | FR-03 to FR-08; BR-01, BR-03, BR-07 |
| **D-02** | At what time does booking close for a scheduled departure? | Determines when new bookings and changes are rejected. | FR-02, FR-08, BR-06 |
| **D-03** | What is the cancellation and refund procedure? | Determines booking statuses, payment adjustments and seat release. | FR-07, FR-08; BR-04, BR-05 |
| **D-04** | What passenger information is mandatory? | Prevents incomplete booking records and unnecessary data collection. | FR-02, FR-06 |
| **D-05** | Are partial payments accepted? | Determines payment status and outstanding balance handling. | FR-07; BR-07 |
| **D-06** | What are the actual weight bands and parcel charges? | Required before automatic tariff calculation can be finalised. | FR-11, FR-19; BR-14 |
| **D-07** | Who receives, stores, loads, transports, accepts and releases parcels at each stage? | Establishes the real custody chain. | FR-13 to FR-15; BR-11, BR-12 |
| **D-08** | What counts as acknowledgement of a parcel handover? | Determines when responsibility changes in the system. | FR-13; BR-11, BR-12 |
| **D-09** | How is a recipient or authorised delegate identified? | Helps prevent release to the wrong person. | FR-15; BR-13 |
| **D-10** | Which roles can create, change, cancel and approve bookings, payments and parcel records? | Needed to finalise access permissions. | FR-07, FR-08, FR-13, FR-17; NFR-04 |
| **D-11** | Which communication channels are officially used for departure and parcel notifications? | Determines whether the system records notifications or requires external integrations. | FR-06, FR-18; scope boundary |
| **D-12** | Which operational reports does the owner or manager actually need? | Prevents unnecessary dashboards and reports. | FR-21 |

## 10.1 Validation method

The analysis team should validate the above through:

- Follow-up interviews with ticketing agents, drivers and parcel handlers.
- Manager or owner confirmation where access becomes possible.
- Observation of passenger booking, boarding and parcel transfer activities where permission is granted.
- Inspection of booking registers, tickets, receipts, passenger manifests, parcel records and handover evidence where permitted.
- Comparison of employee accounts, customer accounts, observation and documentary evidence.

Conflicting accounts should be recorded and investigated, not silently reconciled. Unverified details must remain labelled as assumptions or open decisions.

---

# 11. Requirements Traceability

This section links the final questionnaires and analysed returns to the proposed requirements. It provides an initial traceability path; detailed test-case IDs will be added during testing planning.

## 11.1 Questionnaire-to-requirement mapping

| Evidence source | Questions / pages | Main evidence collected | Related requirements / rules |
|---|---|---|---|
| Passenger questionnaire | Q1-Q3, p.1 | Services used, recency and frequency of use. | Stakeholder/user context; supports interpretation of all passenger and parcel findings. |
| Passenger questionnaire | Q4-Q6, p.1 | Booking channels, seat allocation and proof of booking. | FR-02, FR-03, FR-04, FR-06; BR-02, BR-03. |
| Passenger questionnaire | Q7, p.1 | Duplicate seat, missing booking, no seat available, incorrect ticket details, uncertainty and payment confusion. | FR-02 to FR-08; BR-01, BR-03, BR-07. |
| Passenger questionnaire | Q8-Q9, p.2 | Observed empty seats and travel difficulties. | FR-09, FR-10, FR-18; interpret empty-seat observations as indirect evidence only. |
| Passenger questionnaire | Q10-Q12, p.2 | Parcel problems, proof of sending and arrival notification. | FR-11 to FR-16; BR-09 to BR-13. |
| Passenger questionnaire | Q13-Q15, p.2 | Service ratings, improvement priority and comments. | Supports MoSCoW validation and FR-18, FR-20, FR-21; not a direct specification of features. |
| Owner/staff questionnaire | Q1-Q3, p.3 | Employee role, tenure and tasks performed. | Stakeholders, user classes, FR-17 and NFR-04. |
| Owner/staff questionnaire | Q4-Q10, p.3 | Booking channels, record methods, booking fields, seat allocation, availability, confirmation, changes and cancellations. | FR-01 to FR-08; BR-01 to BR-07. |
| Owner/staff questionnaire | Q11-Q15, p.4 | Boarding checks, booked-versus-travelled comparison, empty seats, departure communication and driver coordination. | FR-09, FR-10, FR-18; BR-08. |
| Owner/staff questionnaire | Q16-Q19, p.4 | Parcel task responsibility, recorded details, identification and handover/arrival checks. | FR-11 to FR-16; BR-09 to BR-13. |
| Owner/staff questionnaire | Q20-Q25, p.5 | Operational problems, frequency, complaint handling, clarity of responsibility and improvement priorities. | FR-17, FR-20, FR-21; BR-15; NFR-05. |

## 11.2 Evidence classification

Significant findings must be classified as one of the following:

- **Direct observation:** a team member witnessed the activity.
- **Employee account:** an employee described a process or event.
- **Customer account:** a customer described a personal service experience.
- **Documentary evidence:** a register, ticket, receipt, manifest or other record supports the finding.
- **Unverified assumption:** a possibility requiring further investigation.

A response from one employee or customer is a useful lead, but is not automatically proof of agency-wide practice. Important requirements should be supported by more than one source where practical.

## 11.3 Requirements-to-user-story traceability

| Requirement IDs | User story IDs |
|---|---|
| FR-01 | US-01 |
| FR-02 | US-02 |
| FR-03 | US-03 |
| FR-04 | US-04 |
| FR-05 | US-05 |
| FR-06 | US-06 |
| FR-07 | US-07 |
| FR-08 | US-08 |
| FR-09 | US-09 |
| FR-10 | US-20 |
| FR-11 | US-10 |
| FR-12 | US-11 |
| FR-13 | US-12 |
| FR-14 | US-13 |
| FR-15 | US-14 |
| FR-16 | US-15 |
| FR-17 | US-16 |
| FR-18 | US-17 |
| FR-19 | US-18 |
| FR-20 | US-19 |
| FR-21 | Could-have; backlog issue optional pending management validation. |

FR-10 is a Should-have requirement and is covered by US-20. FR-21 is Could-have and does not require a GitHub issue under the Must/Should issue rule.

---

# 12. Risks, Limitations and Dependencies

| ID | Risk / limitation | Potential effect | Recommended response |
|---|---|---|---|
| RSK-01 | Small exploratory questionnaire sample. | Findings may not represent all customers or employees. | Use the responses to guide requirements, not to claim population-level percentages. Validate critical issues through further investigation. |
| RSK-02 | Inconsistent or incomplete questionnaire answers. | Incorrect interpretation of survey patterns. | Check original forms, document ambiguous responses and exclude invalid answers from calculations where appropriate. |
| RSK-03 | Employee responsibilities may overlap. | Incorrect role model or access permissions. | Establish actual responsibilities by process activity, not job title alone. |
| RSK-04 | Parcel custody chain is not fully established. | Missing or inaccurate handover workflow. | Map every actual handover through interview, observation and records before finalising the use case and data model. |
| RSK-05 | Booking/payment/cancellation policies are unresolved. | Incorrect booking states, seat-release rules or payment behaviour. | Resolve D-01 to D-05 before detailed design. |
| RSK-06 | Parcel tariff is unavailable. | Automated fee calculation cannot be implemented reliably. | Obtain the approved tariff or defer FR-19. |
| RSK-07 | Connectivity and device conditions are unknown. | The chosen architecture may be impractical at the agency. | Assess the actual operating environment during feasibility and design preparation. |
| RSK-08 | Measurable NFR targets are provisional. | Acceptance tests may measure the wrong thresholds. | Validate NFR-01, NFR-02 and NFR-08 with the agency and technical team. |
| RSK-09 | No management interview may be available. | Management reporting and approval requirements may remain incomplete. | Do not invent management needs; mark FR-21 and related permissions for validation. |

---

# 13. Review, Approval and Change Control

## 13.1 Review responsibilities

| Team | Review responsibility |
|---|---|
| Project Management | Confirm scope, milestones, schedule and project constraints. |
| Analysis | Maintain requirement wording, evidence references, business rules and unresolved decisions. |
| Design | Review whether requirements are sufficiently clear to support process, data, interface and architecture design; prepare the use case diagram. |
| Testing | Review whether requirements and acceptance criteria are objectively testable; propose test cases. |
| Documentation | Maintain the approved SRS version, source references and change history. |

## 13.2 Approval checklist

The SRS should not be marked approved until the team has confirmed that:

- [ ] The problem statement and scope are agreed.
- [ ] Stakeholders and user roles are sufficiently understood.
- [ ] At least 12 functional and 5 non-functional requirements are numbered and testable.
- [ ] Functional requirements are traceable to questionnaire/interview/observation evidence or are clearly marked as derived and pending validation.
- [ ] Candidate business rules are reviewed with the agency where possible.
- [ ] Must, Should, Could and Won't priorities are agreed.
- [ ] Every Must and Should requirement has a GitHub issue with a user story and at least two Given/When/Then acceptance criteria.
- [ ] The three most important use cases have full descriptions.
- [ ] The UML use case diagram is prepared in `docs/diagrams/usecases.drawio.svg`.
- [ ] Open decisions, assumptions, risks and out-of-scope items are documented.
- [ ] Another group has reviewed the SRS for ambiguous or untestable requirements and the team has addressed the feedback.
- [ ] The final `docs/srs.md` has been merged through a pull request.

## 13.3 Change control

The SRS should be maintained in Git at `docs/srs.md`. Each material change to a requirement should be committed with an author and reason. Requirement changes should be reviewed through pull requests in the same manner as code changes.

A change to a requirement may affect its acceptance criteria, use cases, business rules, priorities, test cases or design artefacts. The team should update all affected items to preserve traceability.

---

# 14. References

**[S1]** University of Buea, Faculty of Engineering and Technology. *CEF345 Weeks 2 to 8.pdf*, Week 4: “Systems analysis and requirements”, especially the sections on systems analysis, stakeholders, gathering requirements, functional and non-functional requirements, user stories and acceptance criteria, MoSCoW, use case modelling, the SRS outline and the group assignment. PDF pages 12-18 (Week 4 pages 1-7).

**[S2]** Project team. *Merged_Questionnaires.pdf*. Final passenger questionnaire, pages 1-2; final owner and staff questionnaire, pages 3-5.

**[S3]** Project team. *DATA Analysis.pdf*. 33-page scan of completed passenger and owner/staff questionnaires. Handwritten responses are treated as exploratory evidence; response counts and ambiguous entries should be checked against the original forms before quantitative claims are finalised.

---

# Appendix A - Initial Analysis Conclusions

The strongest requirement themes supported by the available material are:

1. **Passenger bookings and seat allocation:** A consistent booking record, departure-linked seat availability, explicit assignment and prevention of duplicate active seat allocation.
2. **Payments:** A payment record linked to the booking, while the agency's rules for partial payment, confirmation and refunds remain open.
3. **Departure and occupancy:** A manifest and a way to distinguish booked passengers from passengers actually recorded as boarded.
4. **Parcel registration and identification:** Required sender/receiver/destination details, parcel description and weight, a unique reference and searchable records.
5. **Parcel custody and accountability:** An event-based record of who hands over a parcel, who acknowledges receipt and when responsibility changes.
6. **Collection and delivery:** A recorded confirmation that a parcel has been released to the named recipient or an agency-approved delegate.
7. **Access control and auditability:** User permissions and activity history to support accountability where staff responsibilities overlap.

The weaker or less validated areas are management reporting, exact payment rules, parcel tariff details, communication integrations, precise employee permissions and the final parcel handover sequence. These should remain open decisions until confirmed.

# Appendix B - Immediate Next Actions

1. Review FR-01 to FR-21 and NFR-01 to NFR-08 as a team.
2. Obtain answers to D-01 through D-12, prioritising the rules that affect booking and parcel custody.
3. Add the US-20 story to the GitHub issue board and create issues for all other Must and Should requirements.
4. Have the Design team create the use case diagram and review the three full use cases.
5. Have the Testing team challenge the requirements for ambiguity and prepare pass/fail tests from the acceptance criteria.
6. Exchange the SRS with another group, identify at least three ambiguous or untestable requirements in their document, and apply equivalent feedback to this SRS.
7. Update this document, record the review decisions and merge the approved version through a pull request.

**End of SRS Draft 0.1**
