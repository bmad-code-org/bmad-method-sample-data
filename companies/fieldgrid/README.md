# FieldGrid Federal Systems

[All companies](../README.md) · [People](#people) · [Org chart](#org-chart) · [Internal tools](#how-fieldgrid-uses-atlassian)

FieldGrid Federal Systems is a fictional 800-person defense contractor and systems integrator serving the U.S. Department of Defense. It builds military training simulators, conducts applied research and develops software for the people who maintain equipment, run facilities and coordinate logistics. FieldGrid also modernizes long-lived government systems.

**Current focus.** FieldGrid is developing a shared training environment where people at desktop stations, in mixed-reality headsets and at physical equipment trainers can take part in the same exercise. Its research group studies which skills carry over to real equipment and what instructors need to see during a debrief.

## Products and research

**Military simulation and training.** FieldGrid builds instructor stations, immersive trainers and distributed simulations. Its engineers connect new software to physical controls and older training devices. Instructors can review the same moment from different participants’ perspectives. Past work spans equipment maintenance, transport, classroom instruction and field artillery simulation.

**Applied R&D.** FieldGrid funds a research lab alongside its customer programs. Engineers and learning scientists compare how people perform on physical training rigs after practicing on a desktop or in a headset. They also study how instructors use synchronized replay to distinguish a misunderstood procedure from a confusing display. The lab shares findings and prototypes with the Simulation & Training team.

**Field services and logistics.** Two teams develop mobile tools for maintenance crews and dispatch software for regional operations centers. Other programs support facilities, equipment inventories and workforce management.

**Legacy modernization.** FieldGrid maintains COBOL applications on IBM z/OS, including CICS transactions, Db2 data and nightly batch jobs controlled by JCL. Some customers want new interfaces to existing systems. Others are moving selected business functions into services. Operations staff know who depends on each file, and QA compares results while old and new systems run in parallel.

FieldGrid and its customers are fictional. All descriptions use invented details or public, unclassified information.

## How FieldGrid uses Atlassian

Every department uses Atlassian for internal work. Jira records who owns a commitment, its current status and what it depends on. Confluence holds the shared plans, decisions and supporting evidence. A Jira key connects the work to the relevant pages, reviews and builds.

| Work | Where people go |
| --- | --- |
| Strategy and investment | Executives review funding priorities in Confluence and compare commitments, staffing and dependencies across programs in Jira. |
| Research and product discovery | Researchers, designers and product managers collect questions, customer feedback and opportunities in Jira Product Discovery. They keep study notes and design decisions in Confluence and share short demonstrations in Loom. |
| Program delivery | Program managers and product owners use Jira for milestones, epics, stories, defects and acceptance decisions. Product briefs, designs and interface agreements live in linked Confluence pages. |
| Engineering and releases | Teams keep source code and pull requests in Bitbucket. Bitbucket Pipelines runs builds, tests and deployments. Engineers use the Jira key to find the changes behind a release. |
| Independent QA | QA files defects in Jira, links the affected build and records its own test findings and release recommendations in Confluence. |
| Service and operations | IT, Security and DevOps use Jira Service Management for requests, access reviews, incidents, changes and on-call handoffs. Assets tracks equipment and service ownership. Confluence holds recovery procedures and incident reviews. |
| Business operations | Business development and contracts staff track bids, reviews and obligations in Jira. HR, finance and procurement handle onboarding, purchases and approvals through Jira Service Management. Policies and templates live in Confluence. |

Customers and subcontractors work in their own environments. FieldGrid staff record the agreed outcome or an approved reference internally. The customer retains acceptance authority for its contract. A technician’s work order stays in the field service product.

## How they work

**Internal tools.** FieldGrid runs on Jira and Confluence across all departments. Teams use Jira Product Discovery, Jira Service Management, Assets, Bitbucket, Bitbucket Pipelines and Loom as their work requires.

**Engineering.** Simulation engineers use real-time 3D engines, headsets and physical training rigs. Field service teams use TypeScript, React, React Native, SQLite and PostgreSQL. DevEx maintains Rust utilities that compare mainframe exports with records from replacement services.

**Practice.** Product & Design works across three delivery teams. Field & Sync and Dispatch & Alerts share a product line. Simulation & Training draws on the research lab and delivers customer programs. QA reports directly to the CEO.

**BMad.** Experience ranges from first use to several releases. People bring existing Jira work and Confluence decisions into planning and development. They keep the original Jira item current so colleagues can follow the work without the chat.

## Org chart

The chart shows 24 of FieldGrid’s 800 employees and five outside contacts. It follows the reporting lines for one product group, its engineering and research partners and independent QA. Corporate operations appear through their executive lead.

```text
Elena Mercer · President and CEO
├── Sonia Vega · VP of Product & Design
│   ├── Naomi Park · Product manager
│   │   └── Ben Walsh, Hana Ito and Beth Randall · Product owners
│   └── Luis Ortega · Product designer
├── Malcolm Grant · VP of Engineering
│   ├── Yasmin Ellis · Director of Applied Research
│   ├── Imani Cole · Field & Sync → Priya Das and Leo Torres
│   ├── Erik Lund · Dispatch & Alerts → Simone Price and Omar Nasser
│   ├── Theo Nguyen · Simulation & Training → Leila Shaw and Andre Mason
│   └── Val Ortiz (Security), Gabe Patel (DevOps) and Kim Okafor (DevEx)
├── Daniel Cho · Chief operating officer
│   └── Programs, business development, contracts, finance, procurement, HR and IT
└── Ruth Baines · QA lead
    └── Casey Wu · Test engineer
```

Sonia sets portfolio priorities. Naomi allocates product effort within that budget and resolves tradeoffs across teams. Luis leads field research and interaction design. The three product owners report to Naomi and each accepts one team’s work. Malcolm supplies an engineering lead and two full-stack developers per team. Ruth reports her findings to Elena independently of Product, Engineering and Operations.

## People

| Group | People | Responsibility |
| --- | --- | --- |
| Executive office | [Elena Mercer](personas/elena-mercer.md), president and CEO | Company strategy, investment and commitments across business lines |
| Product leadership | [Sonia Vega](personas/sonia-vega.md), VP of Product & Design | Portfolio priorities, product investment and design leadership |
| Engineering leadership | [Malcolm Grant](personas/malcolm-grant.md), VP of Engineering | Engineering staffing, technical standards, research and shared services |
| Operations | [Daniel Cho](personas/daniel-cho.md), COO | Program delivery, business development, contracts and corporate services |
| Applied Research | [Yasmin Ellis](personas/yasmin-ellis.md), research director | Human factors, mixed-reality research and transfer of learning to physical equipment |
| Product & Design | [Naomi Park](personas/naomi-park.md), PM · [Luis Ortega](personas/luis-ortega.md), product designer | Product direction and interaction design across all three teams |
| Field & Sync | [Imani Cole](personas/imani-cole.md), tech lead · [Ben Walsh](personas/ben-walsh.md), PO · [Priya Das](personas/priya-das.md) and [Leo Torres](personas/leo-torres.md), full-stack developers | Technician app, local edits, sync API, photos and work-order revisions |
| Dispatch & Alerts | [Erik Lund](personas/erik-lund.md), tech lead · [Hana Ito](personas/hana-ito.md), PO · [Simone Price](personas/simone-price.md) and [Omar Nasser](personas/omar-nasser.md), full-stack developers | Dispatch console, reassignment, service deadlines and notifications |
| Simulation & Training | [Theo Nguyen](personas/theo-nguyen.md), tech lead · [Beth Randall](personas/beth-randall.md), PO · [Leila Shaw](personas/leila-shaw.md) and [Andre Mason](personas/andre-mason.md), full-stack developers | Contract-specific trainers, simulation systems, integration, instructor tools and debriefs |
| Quality Assurance | [Ruth Baines](personas/ruth-baines.md), QA lead · [Casey Wu](personas/casey-wu.md), test engineer | Independent verification, field exercises and release recommendations |
| Security, DevOps & DevEx | [Val Ortiz](personas/val-ortiz.md), Security · [Gabe Patel](personas/gabe-patel.md), DevOps · [Kim Okafor](personas/kim-okafor.md), DevEx | Customer data boundaries, production operations and tools used across the company |

### External contacts

[Dana Wells](personas/dana-wells.md) represents a DoD facilities customer. [Tess Ward](personas/tess-ward.md) and [Leon Brooks](personas/leon-brooks.md) work for North Quay Mechanical, a service provider. [Morgan Tate](personas/morgan-tate.md) and [Devon Hart](personas/devon-hart.md) are instructors with different specialties. These five people work outside the company.
