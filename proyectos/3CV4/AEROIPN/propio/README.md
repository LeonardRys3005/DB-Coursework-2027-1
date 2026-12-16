# Original Project | AEROIPN

Flight Reservation System

IPN - ESCOM | Database Course | Group 3CV4 | Semester 2027-1

[Back to the portfolio](../README.md)

## Run and verify

### Project links

- [Public application on Render](https://aeroipn.onrender.com)
- [Source repository](https://github.com/carlosmedina12/MedinaAngelesCarlosAntonio3CV4_ISC)
- [Submitted revision: c54aa27](https://github.com/carlosmedina12/MedinaAngelesCarlosAntonio3CV4_ISC/tree/c54aa27/aeroipn)
- [Technical documentation](https://github.com/carlosmedina12/MedinaAngelesCarlosAntonio3CV4_ISC/blob/c54aa27/aeroipn/README.md)
- [Implementation Pull Request #10](https://github.com/carlosmedina12/MedinaAngelesCarlosAntonio3CV4_ISC/pull/10)

### Technologies

| Component | Technology |
| --- | --- |
| Frontend | HTML, CSS and JavaScript |
| Backend | PHP |
| Web server | Apache |
| DBMS | PostgreSQL |
| Local environment | Docker and Docker Compose |
| Public hosting | Render |
| Cloud database | Neon |
| Version control | Git and GitHub |

### Local installation

Prerequisites:

- Git.
- Docker Desktop.
- Docker Compose.
- Database configuration according to the technical documentation.

Clone the repository:

```bash
git clone https://github.com/carlosmedina12/MedinaAngelesCarlosAntonio3CV4_ISC.git
cd MedinaAngelesCarlosAntonio3CV4_ISC
git checkout c54aa27
cd aeroipn
```

Configure the environment variables following the technical README. Database credentials must not be committed to the repository.

Start the services:

```bash
docker compose up --build -d
docker compose ps
```

Open the local application:

http://localhost:8080

The local PostgreSQL service uses host port 5433.

The application can also connect to the cloud database when configured accordingly.

For detailed initialization, configuration and verification procedures, consult the technical documentation linked above.

## Partial 1

### Project idea

AEROIPN is a web application designed to manage flight reservations through a relational database.

The project addresses the need to organize flight information, passenger records, reservations and seat availability in a centralized system.

Users can consult available flights and submit reservations through a web interface. The backend processes the requests and stores the corresponding information in PostgreSQL.

### Project objectives

- Design a relational database for flight reservations.
- Represent entities, relationships and cardinalities.
- Implement specialization through an extended entity-relationship model.
- Preserve referential integrity.
- Calculate flight availability from stored reservations.
- Provide a publicly accessible application connected to a database.

### Entity-Relationship model

The ER model represents the main entities and relationships of the flight reservation domain.

![Entity-Relationship model](docs/img/parcial-1/modelo-er.png)

### Extended Entity-Relationship model

The EER model introduces flight specialization.

The VUELO entity is specialized into:

- VUELO_NACIONAL.
- VUELO_INTERNACIONAL.
- VUELO_CHARTER.

The specialization is disjoint and total.

Disjointness means that a flight belongs to only one subtype.

Total completeness means that every flight must belong to a subtype.

These constraints are implemented in PostgreSQL through the relational structure and deferred constraint triggers.

![Extended Entity-Relationship model](docs/img/parcial-1/modelo-eer.png)

### Relational model

The final database contains ten tables.

| Table | Purpose |
| --- | --- |
| pasajero | Passenger information |
| aeropuerto | Airport information |
| aerolinea | Airline information |
| aeronave | Aircraft information |
| vuelo | General flight information |
| reservacion | Passenger reservations |
| pago | Payment-related data structure |
| vuelo_nacional | Domestic flight specialization |
| vuelo_internacional | International flight specialization |
| vuelo_charter | Charter flight specialization |

![Relational model](docs/img/parcial-1/modelo-relacional.png)

### Model implementation

The relational model is implemented using PostgreSQL tables, primary keys, foreign keys and integrity constraints.

The flight subtypes reference the corresponding parent flight.

The database scripts are available in the submitted source revision.

- [Database scripts](https://github.com/carlosmedina12/MedinaAngelesCarlosAntonio3CV4_ISC/tree/c54aa27/aeroipn/db)
- [Exported diagrams](https://github.com/carlosmedina12/MedinaAngelesCarlosAntonio3CV4_ISC/tree/c54aa27/aeroipn/docs/diagramas)


### Editable database models

The editable models were reconstructed from the final PostgreSQL schema and the documented entity-relationship design.

| Model | Editable source | Exported diagram |
|---|---|---|
| ER | [Mermaid source](docs/modelos/modelo-er.mmd) | [ER diagram](docs/img/parcial-1/modelo-er.png) |
| EER | [Mermaid source](docs/modelos/modelo-eer.mmd) | [EER diagram](docs/img/parcial-1/modelo-eer.png) |
| Relational | [DBML source](docs/modelos/modelo-relacional.dbml) | [Relational diagram](docs/img/parcial-1/modelo-relacional.png) |

The Mermaid files can be edited using Mermaid Live Editor.

The DBML file can be edited using dbdiagram.io.

The relational model represents the ten implemented tables, including primary keys, foreign keys and alternative candidate keys.

Additional business rules and triggers are documented in the PostgreSQL scripts.

These editable files are reconstructed versions of the final models, rather than the original diagram source files.

### Published application

The initial landing page introduced the project, its visual identity and a demonstration flight search interface.

The original implementation is preserved in commit 589fee5.

- [Original landing page source code](https://github.com/carlosmedina12/MedinaAngelesCarlosAntonio3CV4_ISC/tree/589fee5/aeroipn)

#### Original landing page evidence

![Original AEROIPN landing page](docs/img/parcial-1/landing-original.png)

The screenshot was obtained by recovering and opening the historical source code locally.

The original GitHub Pages URL currently returns a 404 error. Therefore, this screenshot documents the original design rather than an active public deployment.

#### Current public application

The final version incorporates a functional reservation system connected to PostgreSQL.

- [Public AEROIPN application on Render](https://aeroipn.onrender.com)


## Partial 2

### Public application connected to PostgreSQL

AEROIPN was deployed on Render and connected to a PostgreSQL database hosted on Neon.

This configuration allows users to access the application from external networks without requiring the development computer to remain running.

### Deployment architecture

The application follows a client-server architecture.

```mermaid
flowchart TD
    A[User browser or mobile device]
    B[Internet and HTTPS]
    C[Render web service]
    D[Apache and PHP backend]
    E[Neon PostgreSQL database]

    A --> B
    B --> C
    C --> D
    D -->|SQL over TLS| E
    E -->|Query results| D
    D -->|Application response| A
```

The frontend receives user input and communicates with the PHP backend.

The backend validates the request, communicates with PostgreSQL and returns the reservation result.

Database credentials are managed through environment configuration rather than being published in the repository.


### Architecture diagram files

The following diagram represents the public deployment of AEROIPN using Render, Docker, Apache, PHP and Neon PostgreSQL.

![AEROIPN architecture](docs/img/parcial-2/arquitectura-aeroipn.png)

[Editable architecture diagram (Mermaid)](docs/arquitectura-aeroipn.mmd)


### Database design and integrity

The relational design separates passenger, flight, airline, airport, aircraft and reservation information into different tables.

The design reduces unnecessary duplication and establishes relationships through foreign keys.

Flight specialization is implemented using separate subtype tables.

The principal business rules include:

- Each reservation corresponds to one passenger and one flight.
- Flight availability is calculated from capacity and active reservations.
- Reservations must reference existing database records.
- Every flight must belong to exactly one flight subtype.
- Database constraints preserve referential integrity.


### Normalization rationale

The normalization analysis is based on the implemented PostgreSQL schema and the integrity constraints defined in `db/init.sql`, `db/restricciones.sql` and `db/disponibilidad.sql`.

#### Candidate keys and functional dependencies

The following table identifies the candidate keys supported by the declared primary key, UNIQUE and NOT NULL constraints.

| Relation | Primary key | Alternative candidate key | Main functional dependency |
|---|---|---|---|
| pasajero | id_pasajero | correo | id_pasajero → nombre, correo, telefono |
| aeropuerto | codigo_iata | None declared | codigo_iata → nombre, ciudad, estado, pais |
| aerolinea | id_aerolinea | codigo_aerolinea | id_aerolinea → nombre, pais_origen, codigo_aerolinea |
| aeronave | id_aeronave | matricula | id_aeronave → matricula, fabricante, modelo, anio_fabricacion |
| vuelo | id_vuelo | None declared | id_vuelo → numero_vuelo, departure and arrival attributes, capacidad, estado and foreign keys |
| reservacion | id_reservacion | None declared | id_reservacion → fecha_reservacion, estado, id_pasajero, id_vuelo |
| pago | id_pago | id_reservacion | id_pago → fecha_pago, monto, metodo_pago, estado_pago, id_reservacion |
| vuelo_nacional | id_vuelo | None declared | id_vuelo → requiere_identificacion |
| vuelo_internacional | id_vuelo | None declared | id_vuelo → pais_destino, requiere_pasaporte |
| vuelo_charter | id_vuelo | None declared | id_vuelo → empresa_contratante, tipo_servicio |

Alternative candidate keys also determine the remaining attributes of their corresponding relations.

The combination of id_pasajero and id_vuelo is conditionally unique for active reservations through a partial unique index. It is not a candidate key for the complete reservation relation because cancelled reservations may remain in the historical records.

The flight number is not treated as a candidate key because it does not have a UNIQUE constraint and may identify recurring flights.

#### First Normal Form (1NF)

All ten relations use atomic attributes and avoid repeating groups or multivalued columns.

Passenger information, airport information, flight information and reservation information are represented as independent records.

Each relation has a declared primary key.

The implemented schema satisfies the First Normal Form under the intended interpretation of its attributes.

#### Second Normal Form (2NF)

All identified candidate keys consist of a single attribute.

Therefore, no non-key attribute can depend on only a proper subset of an identified candidate key.

For example, passenger information depends on id_pasajero or correo, while aircraft information depends on id_aeronave or matricula.

The schema satisfies the Second Normal Form with respect to the identified candidate keys.

#### Third Normal Form (3NF)

The design separates information according to its functional dependencies.

Examples:

- Passenger names and contact information are stored in pasajero rather than reservacion.
- Airport names, cities and countries are stored in aeropuerto rather than vuelo.
- Airline information is stored in aerolinea.
- Aircraft manufacturer and model are stored in aeronave.
- Payment information is stored separately in pago.
- Flight subtype attributes are stored in their corresponding specialization tables.

This separation reduces transitive dependencies and minimizes insertion, update and deletion anomalies.

The schema is consistent with Third Normal Form under the identified functional dependencies and the documented business assumptions.

#### Boyce-Codd Normal Form (BCNF)

A relation satisfies BCNF when every determinant of a non-trivial functional dependency is a superkey.

Under the identified key-based functional dependencies, the ten relations are consistent with BCNF.

However, a complete formal certification would require identifying all additional semantic dependencies in the application domain.

For example, additional dependencies involving geographical attributes or aircraft characteristics would require further analysis.

#### Design decisions and potential redundancy

The available seat count is not stored as an independent attribute.

Instead, the disponibilidad_vuelos view calculates availability using flight capacity and the number of active reservations.

For scheduled flights:

Available seats = Flight capacity - Active reservations

For cancelled or completed flights, availability is zero.

This decision avoids redundant stored values and reduces the possibility of inconsistencies.

Flight capacity is interpreted as the capacity assigned to a specific flight rather than a fixed aircraft attribute.

A potential redundancy exists in vuelo_internacional.pais_destino because the destination country can also be obtained through the destination airport.

This attribute is retained in the implemented specialization model. A future refinement could derive it from aeropuerto or introduce a consistency constraint.

#### Integrity constraints

Normalization is complemented by the following database mechanisms:

- PRIMARY KEY constraints identify individual records.
- FOREIGN KEY constraints preserve referential integrity.
- UNIQUE constraints enforce alternative candidate keys.
- CHECK constraints validate reservation states, flight states, payment states and positive amounts.
- A partial unique index prevents duplicate active reservations for the same passenger and flight.
- Deferred constraint triggers validate total and disjoint flight specialization for the covered insert, update and delete operations.
- A reservation trigger validates flight availability and uses row locking to prevent concurrent reservation requests from exceeding capacity.

The specialization trigger implementation could be strengthened to validate subtype primary-key updates explicitly.

#### Conclusion

The AEROIPN database design separates operational entities, reduces unnecessary duplication and implements integrity rules directly in PostgreSQL.

The schema satisfies 1NF and 2NF under the identified candidate keys and is consistent with 3NF and BCNF under the documented functional dependencies.

Potential semantic redundancies and additional integrity improvements are identified as future refinements rather than claiming unrestricted formal compliance.

No database schema modifications were required for this documentation analysis.

### External network verification

A test reservation was submitted from a mobile device using the public application.

The reservation was subsequently verified in the Neon database.

The successful mobile test produced reservation ID 13.

### Evidence for Partial 2

| Evidence | Description |
| --- | --- |
| [Public application](docs/img/parcial-2/pagina-publica.png) | Application accessible through the public URL |
| [Mobile reservation](docs/img/parcial-2/reservacion-celular.png) | Reservation submitted from a mobile device |
| [Database record](docs/img/parcial-2/registro-neon.png) | Verification of the stored reservation in Neon |
| [Render deployment](docs/img/parcial-2/despliegue-render.png) | Public hosting deployment |

#### Public application

![Public application](docs/img/parcial-2/pagina-publica.png)

#### Mobile reservation

![Mobile reservation](docs/img/parcial-2/reservacion-celular.png)

#### Database verification

![Database verification](docs/img/parcial-2/registro-neon.png)

#### Deployment

![Render deployment](docs/img/parcial-2/despliegue-render.png)


### Relational algebra and SQL verification

**Question:** Which airports are located in Mexico, and in which cities are they located?

The complete airport table, containing eight records, was extracted from the local PostgreSQL database and loaded into RelaX.

**Relational algebra:**

π codigo_iata, ciudad (σ pais = 'Mexico' (aeropuerto))

**Equivalent SQL:**

```sql
SELECT DISTINCT codigo_iata, ciudad
FROM aeropuerto
WHERE pais = 'Mexico';
```

**Operators:**

- Selection: filters airports located in Mexico.
- Projection: retrieves the airport code and city.

**Verification results:**

| Airport code | City |
| --- | --- |
| MEX | Ciudad de Mexico |
| NLU | Zumpango |
| CUN | Cancun |
| GDL | Guadalajara |
| MTY | Monterrey |

Both RelaX and PostgreSQL returned the same five records. Differences in row ordering do not affect relational equivalence.

**Execution evidence:**

| RelaX expression | Operator tree |
| --- | --- |
| ![RelaX query](docs/img/parcial-2/relax-consulta.png) | ![Operator tree](docs/img/parcial-2/relax-arbol.png) |

| RelaX results | PostgreSQL results |
| --- | --- |
| ![RelaX results](docs/img/parcial-2/relax-resultado.png) | ![SQL results](docs/img/parcial-2/sql-resultado.png) |


## Partial 3

### Finished application

The final implementation provides:

- Public access through Render.
- Flight consultation.
- Passenger information registration.
- Flight reservation processing.
- Availability calculations.
- PostgreSQL persistence.
- Relational integrity constraints.
- Flight specialization.
- Local execution through Docker.

The database also includes reservation status and payment-related structures.

Cancellation management through the user interface and actual payment processing are outside the implemented scope.

### Reproduction of a reservation

1. Open the public application.
2. Consult the available flights.
3. Select a flight with available capacity.
4. Enter valid demonstration passenger information.
5. Confirm the reservation.
6. Record the reservation identifier.
7. Verify the corresponding database record.
8. Compare flight availability before and after the reservation.

The demonstration uses fictitious passenger information.

Example test email:

`demo.final@example.com`

### Database verification

The reservation identifier returned by the application is used to locate the corresponding record in PostgreSQL.

The verification procedure and database scripts are documented in the submitted technical README.

The database constraints and application validation help prevent inconsistent operations.

### Evidence for Partial 3

#### 1. Public application

![Public application](docs/img/parcial-3/pagina-publica.png)

#### 2. Successful mobile reservation

![Mobile reservation](docs/img/parcial-3/reservacion-celular.png)

#### 3. Stored database record

![Database record](docs/img/parcial-3/registro-neon.png)

#### 4. Flight availability verification

![Availability](docs/img/parcial-3/disponibilidad-neon.png)

#### 5. Local reservation test

![Local reservation](docs/img/parcial-3/instalacion-local-reservacion.png)

#### Additional evidence

Local database tables:

![Database tables](docs/img/parcial-3/instalacion-local-tablas.png)

Local database verification:

![Local verification](docs/img/parcial-3/instalacion-local-verificacion.png)

Public deployment:

![Render deployment](docs/img/parcial-3/despliegue-render.png)

### Final revision

- [Final source code](https://github.com/carlosmedina12/MedinaAngelesCarlosAntonio3CV4_ISC/tree/c54aa27/aeroipn)
- [Final database scripts](https://github.com/carlosmedina12/MedinaAngelesCarlosAntonio3CV4_ISC/tree/c54aa27/aeroipn/db)
- [Final exported diagrams](https://github.com/carlosmedina12/MedinaAngelesCarlosAntonio3CV4_ISC/tree/c54aa27/aeroipn/docs/diagramas)
- [Technical documentation and tests](https://github.com/carlosmedina12/MedinaAngelesCarlosAntonio3CV4_ISC/blob/c54aa27/aeroipn/README.md)

### Course practices

[Team coursework repository](https://github.com/carlosmedina12/MedinaAngelesCarlosAntonio3CV4_ISC)

## Video demonstration

[Watch the final video demonstration on YouTube](https://youtu.be/7E50fZiQXHg)

## Contributions

| Team member | Contribution |
| --- | --- |
| Campos Ramirez Daniela | Database modeling, application implementation, database integration, deployment, testing and documentation |
| Medina Angeles Carlos Antonio | Team project development and collaboration; individual evidence to be completed |
| Rivera Martinez Carlos | Team project development and collaboration; individual evidence to be completed |

Additional external network tests by team members are in progress.

## Credits and AI disclosure

AEROIPN was developed as an academic project for the Database course at ESCOM, IPN.

ChatGPT was used as a supporting tool for technical explanations, database modeling, code assistance, debugging and documentation.

The project uses demonstration data and does not process real airline tickets or actual payments.

[Back to the portfolio](../README.md)
