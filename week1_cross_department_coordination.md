# Week 1 - Cross-Department Coordination Notes (Lauren Yee)

**Project:** AYC IT Healthcare - Healthcare Access Intelligence Platform  
**Role:** Database and Business Intelligence Engineer  
**Prepared:** November 16, 2026  
**Contacts:** Aleksandra Georgieva (Healthcare Research Coordinator) and Wenfei Guo (Data Science Project Lead)

## 1. Purpose

These notes summarize coordination with the Healthcare Research Department and Data Science Project Lead during Week 1. They document resources shared, decisions confirmed, and questions that remain open for the preliminary database design.

## 2. Healthcare Research Coordination - Aleksandra Georgieva

**Contact method:** Email

### Information Requested

I contacted Aleks to request the Master Dataset Registry, available data dictionaries, and source documentation. I also asked about dataset fields, reporting periods, geographic identifiers (including county and Census tract), how research files are organized, and where updates would be tracked.

### Response and Resources Received

Aleks explained that the Master Dataset Registry was not yet complete due to the Healthcare Research team still in the process of coordinating and verifying findings. She shared the current working registry, source documentation, and research standards, and granted me access to the Healthcare Research shared Google Drive.

She said she would update the registry after combining and verifying the team's findings.

### Implications for Database Work

The available registry and source materials can inform the preliminary schema, but they should not be treated as a finalized specification.
Dataset fields, geographic levels, reporting periods, and future additions will need to be checked against updated, verified research documentation.

## 3. Data Science Coordination - Wenfei Guo

**Contact method:** Discord

### Documentation Standards - November 11, 2026

Wenfei shared an initial draft of the department's Technical Documentation Standards and invited input on what additional information would help future database integration.

**Reference:** Technical Documentation Standards (internal AYC Drive file)

### Architecture, Environment, and File Organization - November 11, 2026

I asked whether the Healthcare Access tables should be designed separately from the broader departmental database, whether PostgreSQL should be set up locally or in a shared environment, and where to find `00_README.md`.

Wenfei confirmed that:

1. **Project scope:** The Week 1 Healthcare Access schema should be designed separately for now. Its relationship to the broader departmental architecture can be revisited later.
2. **Development environment:** A shared PostgreSQL environment had not been confirmed, so local database development and testing were appropriate.
3. **File organization:** `00_README.md` is located in the root of the Data Science shared Google Drive and describes the directory structure and naming conventions.
4. **Research dependencies:** The Master Dataset Registry was still in progress. Wenfei said the outstanding questions would be recorded in the team's Technical Dependencies & Open Issues for follow-up.

**Reference:** 00_README.md (internal AYC Drive file)

### Week 1 Progress and Communication - Follow-up Exchange

I informed Wenfei that I was finalizing the Week 1 deliverables and asked about the appropriate contact for future project updates.

Wenfei confirmed that he is the Data Science Project Lead and that I can contact him directly with project questions. He advised finishing Week 1 before moving on to Week 2 and explained that the missed introductory meeting largely covered the project introduction and Discord invitation.

Wenfei also confirmed that `contact@aycit.org` had worked for contacting Chisom. No separate direct email address was established in the messages reviewed.

## 4. Decisions and Current Status

| Topic | Decision or Status |
|---|---|
| Week 1 database scope | Design the Healthcare Access database separately from the broader departmental architecture for now. |
| PostgreSQL environment | Develop and test locally; shared PostgreSQL environment not yet confirmed. |
| Shared file organization | Follow the root `00_README.md` and the Data Science shared Drive folders. |
| Dataset Registry | Preliminary and subject to updates after Healthcare Research verification. |
| Research materials | Current registry, source documentation, research standards, and shared Drive access provided by Aleks. |
| Documentation standards | Draft shared by Wenfei; feedback invited, but no revisions confirmed in these messages. |
| Project communication | Wenfei is the direct contact for Data Science project questions. |

## 5. Outstanding Questions and Dependencies

- Obtain and review the finalized Master Dataset Registry when Aleks publishes an updated version.
- Confirm which data dictionaries and field definitions are available for each approved source.
- Confirm reporting periods, source-specific geographic identifiers, and any transformations needed to link datasets reliably.
- Revisit how the Healthcare Access schema fits into the broader Data Science architecture when the team is ready.
- Confirm whether a shared PostgreSQL environment will be provided and how database access or backups should be managed.
- Review the draft Technical Documentation Standards for any additional database-integration requirements.

## 6. Next Steps

Continue documenting the preliminary local database, maintain source metadata and geographic definitions, and check future updates from Aleks and Wenfei before integrating additional datasets.