# Assigned project · Ekaizen

## Run and verify

- *Tested environment.*
  - Database and authentication: online Supabase project (PostgreSQL + Supabase Auth, with RLS), set up on Windows. The open-api Edge Function (Deno/TypeScript) serves the open API.
  - Frontend: Ubuntu <version>, static files (HTML5, CSS3, vanilla JavaScript, Supabase JS SDK v2 loaded from jsDelivr), served with Python 3 on port 8000. No build step.
  - Local testing in Docker containers: <briefly describe, or remove this line if it does not apply>.
  - Prerequisites: Git, Python 3, a modern browser, a Supabase project with an email provider configured, and an Internet connection. Camera scanning (BarcodeDetector) requires HTTPS or localhost.

- *Setup.*

  bash
  git clone https://github.com/Xavxd/eKaizen.git
  cd eKaizen
  

  1. In Supabase, open the SQL Editor and run the files in supabase/migrations/ *in order* (20261210000000_organization_dashboard.sql, then ..0100_01_identidad.sql through ..0600_06_api.sql).
  2. Edit frontend/assets/js/supabase-client.js with the project URL and the publishable key (or anon key). Never use the service_role key.
  3. In Supabase Auth, add http://localhost:8000 and the GitHub Pages URL to the allowed redirect URLs.
  4. Serve the site from the repository root (do not open it with file://):

     bash
     python3 -m http.server 8000
     

     Open <http://localhost:8000/>.
  5. Deploy the open API: supabase functions deploy open-api.

  Sample configuration file: With SUPABASE_URL = "https://<project-ref>.supabase.co" and SUPABASE_KEY = "<publishable_key>".

- *Submitted revision.* [Source tree at the submitted commit or tag](https://github.com/Xavxd/eKaizen/tree/main).

- *Public demo.*
  - [Public application](https://xavxd.github.io/eKaizen/): member registration and organization request, login, personal dashboard (activity codes, points, rewards, redemptions) and organization dashboard (profile, campaigns, rewards, staff, verifications).
  - [GitHub Pages](https://xavxd.github.io/eKaizen/index.html): publishes the static frontend files, connected to the online Supabase database.
  - *How to verify that the online database saved a test record:*
    1. On the public page, note the "Registered new heroes" counter.
    2. Register a test member at register.html and confirm the email.
    3. Reload the page: the counter (contar_heroes, which counts rows in usuario) increases by 1.
    4. In Supabase: Authentication → Users shows the email, and in the SQL Editor SELECT * FROM usuario ORDER BY 1 DESC LIMIT 1; returns the new row.
    5. Open API: curl -H "x-api-key: <key>" https://<project-ref>.supabase.co/functions/v1/open-api/impact returns data.

<p>
  <a href="#partial-1"><img alt="See Partial 1" src="https://img.shields.io/badge/Partial%201-6F1D46?style=for-the-badge"></a>
  <a href="#partial-2"><img alt="See Partial 2" src="https://img.shields.io/badge/Partial%202-6F1D46?style=for-the-badge"></a>
  <a href="#partial-3"><img alt="See Partial 3" src="https://img.shields.io/badge/Partial%203-6F1D46?style=for-the-badge"></a>
  <a href="../README.md"><img alt="Back to the portfolio" src="https://img.shields.io/badge/Portfolio-116466?style=for-the-badge"></a>
</p>

## Partial 1

- **Download.** Link the [original repository](https://github.com/Xavxd/eKaizen/tree/main) and the [commit or tag you downloaded](https://github.com/Xavxd/eKaizen/commits/main). Link your [fork](https://github.com/Xavxd/Seismic-Data-Visualization-System-A-X/tree/main) if you used one.
- **Original reading.** Link the [original article](P1_ARTICLE_URL). Identify its title, authors, and DOI or publication source, cite it in APA 7, and explain the problem, data, model, and result your team identified.
- **Reconstructed model.** Link the [EER domain model and its correspondence with the published schema](https://github.com/Xavxd/eKaizen/blob/main/docs/eer_proyecto_propio-1.png) if you documented them in the practices.

### Evidence for Partial 1

| Screenshot | What it verifies |
| --- | --- |
| [Original article](../propio/docs/img/parcial-1/01-articulo-original.png) | Title, authors, and DOI if available, or the publication source |
| [Original repository and revision](../propio/docs/img/parcial-1/revision_propio.jpeg) | Project location and the commit or tag downloaded |
| [Downloaded folder](../propio/docs/img/parcial-1/folder_propio.png) | Project files on the computer |
| [Source, data, or schema](../propio/docs/img/parcial-1/data_sismic.png) | Where the repository or article shows or describes the data and database |

## Partial 2

- **Updated article.** Link the [updated manuscript](https://azcatl.azc.uam.mx/index.php/azcatl/article/view/75) and cite the version you used in APA 7. Link the corresponding code and data revision. Compare the problem, data, method, and result with the reading from Partial 1.
- **Local clones.** Each team member clones the repository on their own computer and provides a screenshot identified with their GitHub username.
[screenshot 1 ](../propio/docs/img/parcial-2/sismic_a.png)
[screenshot 2 ](../propio/docs/img/parcial-2/sismic_x.jpeg)
- **Relational algebra and SQL.** Link the [three queries from the backend or documentation](https://github.com/Xavxd/eKaizen/blob/main/docs/ficha-modelos.md). Provide the question, algebraic expression, operator tree, runnable SQL, and results from the database you set up.
- **Relational model or normalization.** Link the [relational model or normalization analysis](https://github.com/Xavxd/eKaizen/blob/main/docs/ficha-modelos.md). If you document the warehouse's normalization, identify the normal form of each dimension, the transitive dependencies it retains, and how those dependencies support analysis.
- **Proposed improvements.** Link the [issues for the proposed improvements](https://github.com/AndresGzX/PortafolioDelEquipoAX/tree/main/practica2/Ejercicio6_Propuesta_De_Mejora). For each, describe the limitation, proposed change, and how you would verify it.

### Evidence for Partial 2

| Screenshot | What it verifies |
| --- | --- |
| [Updated article](../propio/docs/img/parcial-2/01-articulo-actualizado-sismos.png) | Identity and version of the manuscript used |
| [Repository cloned by @AndresGzX](../propio/docs/img/parcial-2/clone_repo_a.jpeg) | Repository cloned on this team member's own computer |
| [Relational algebra query and result](../propio/docs/img/parcial-2/algebra_relacional.png) | Executed expression and its result |
| [Relational model or normalization](../propio/docs/img/parcial-2/algebra_relacional.png) | Project schema or analysis of the normal forms |

Include one clone screenshot per team member and screenshots of the relational algebra queries and their results.
### Aportaciones extras
## Data Loading and Implementation

To populate the *Municipal Public Works* Data Warehouse, I designed and implemented an automated loading pipeline in **Python**. Because no ready-to-use public dataset existed for this case study, I used the official portals of **Obra Pública Abierta (SHCP)** (Open Public Works) and the **Sistema de Recursos Federales Transferidos (SRFT)** (Federal Transferred Resources System), along with their data dictionaries, as references to define the variable structure, the catalogs, and realistic data ranges before generating the records.

### Methodology and implementation steps:

1. **Domain mapping and synthetic data design:**
   * I analyzed the Data Warehouse's relational/dimensional schema and the official data dictionaries to identify the required entities, their data types, primary keys, foreign keys, and business rules.
   * I implemented Python generator functions that build coherent synthetic records (catalogs, public works projects, amounts, dates, and relationships between entities), making sure the data made analytical sense for validating the project's queries and metrics.

2. **Secure connection configuration:**
   * I separated the access configuration from the program logic by using **environment variables** (for example, loaded from a local `.env` file excluded through `.gitignore`).
   * This way, the database engine credentials, host, port, and database name are injected at runtime without exposing passwords or sensitive data in the GitHub repository.

3. **Topological load ordering (referential integrity):**
   * I structured the execution flow to strictly follow the model's dependency hierarchy: first the **parent tables / dimensions / catalogs** are populated, and once their identifiers are confirmed, the **child tables / fact tables** are loaded.
   * This order avoids `FOREIGN KEY` conflicts and guarantees consistency across all entities from the start.

4. **Bulk loading and transaction handling:**
   * Instead of running individual row-by-row inserts, I grouped the records to perform **bulk loads**, reducing network latency and significantly speeding up the population time.
   * I wrapped the whole process in a **single atomic transaction** (all-or-nothing): if any validation, data type, or constraint exception occurs during the process, an automatic `ROLLBACK` leaves the database untouched and prevents partial or corrupted loads. Only when all stages finish successfully is the transaction confirmed with `COMMIT`.

5. **Idempotency and result verification:**
   * I designed the script to be **repeatable** during the development and testing phases, allowing the load to be cleaned or re-run in a controlled way without creating inconsistent duplicates.
   * When execution finishes, the program queries and prints the **row count** for each affected table to the console, enabling immediate auditing of the inserted records.
## Partial 3

- **Implementation.** Build on the proposals from Partial 2. For each improvement, link the issue, the pull request or commit that implements it, and the evidence used to verify the change.
- **Verification.** Use comparable data and criteria. Record the steps and results before and after the change. Link the scripts and any configuration adjustments needed to reproduce the results.
- **Final models.** If the design changed, link both the [editable](https://www.figma.com/design/dkmJCSqanfFfssOy4xwwuh/eer_proyecto_propio?node-id=4014-441&t=x37fLcEZ0iCjOzHH-1) and [exported](https://github.com/Xavxd/eKaizen/blob/main/docs/eer_proyecto_propio-1.pdf)
[editable](https://www.figma.com/design/BwBdOap3Cgy6yMKsVQJygY/Modelo_Relacional_Proyecto_Propio?node-id=14-80&t=eYT1G9sHfRn3x088-1) and [exported](../propio/docs/img/parcial-3/relacional_propio.pdf) versions of the final EER and relational models. Explain how they map to the [implemented schema](https://github.com/Xavxd/eKaizen/blob/main/README.md).
- **Demo.** Link the [submitted revision](https://github.com/Xavxd/eKaizen), the [complete project demo on YouTube](https://youtu.be/A8mDS2NndLQ), that compare results with the article or dashboard. Include applicable work through Practice 11 or 12, depending on the group. Aim for up to 15 minutes for the demo. If one video covers both projects, link to the timestamp where the assigned project's demo starts.

### Evidence for Partial 3

| Proposed improvement | Implementation | Screenshot | Verification |
| --- | --- | --- | --- |
| [Issue from Partial 2](IMPROVEMENT_ISSUE_URL) | [Pull request or commit](IMPROVEMENT_CHANGE_URL) | [Result of the improvement](docs/img/parcial-3/mejora-01.png) | [Test with before-and-after results](IMPROVEMENT_TEST_URL) |

Include at least one screenshot per implemented improvement. Describe what it shows and link reproducible evidence for the before-and-after comparison.

[Automated checks](CHECKS_URL), when available.

## Contributions and credits

| Team member | Contribution | Evidence |
|---|---|---|
| Alvarez Cariño Jonathan Xavier | Frontend: designed and built the web interface with HTML and CSS (public page, registration, member dashboard and organization dashboard); implemented the client logic in JavaScript (login and navigation, registration, session management, dashboards); connected the frontend to Supabase (Auth and RPC calls through the Supabase JS SDK), handling the JSON requests and responses; tested queries and data with psql. Partials 1, 2 and 3. | [Commits or pull requests](https://github.com/Xavxd/Seismic-Data-Visualization-System-A-X/commits/main) |
| Ramírez Rodríguez Andrés | Backend: designed and implemented the Supabase/PostgreSQL database from the relational model (versioned migrations, RPC functions, Row Level Security), configured Supabase Auth and built the open API (Edge Function open-api). Partials 1, 2 and 3. | [Commits or pull requests](https://github.com/AndresGzX/Seismic-Data-Visualization-System/commits/main) |

*Credits*

- Technologies: Supabase (Auth, PostgreSQL, Edge Functions), Supabase JavaScript SDK v2 (MIT), qrcode-generator (MIT), normalize.css (MIT), GitHub Pages. <Add any other library or asset reused, with its license.>
