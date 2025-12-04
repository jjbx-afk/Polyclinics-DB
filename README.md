# Polyclinics-DB-exercice

This is one of my first DB exercice.

The goal was to design a relational database schema for managing patients, doctors, consultations, and medical specialties across multiple polyclinics. It focuses modeling the relationships between them. such as : 

- Patient *(Identified by a unique file number. Includes name, address, and phone number.)*
- General Practitioner *(Identified by a unique registration number. Includes name and phone number.)*
- Polyclinic *(Defined by its location, official name, and phone number.)*
- Consultation *(Identified by a unique ID and a date. Represents a medical visit.)*
- Specialist Doctor *(Identified by a unique registration number and described by a name.)*
- Medical Specialty *(Defined by a name representing the specialist’s field of expertise.)*

I've made :

- A complete UML class diagram (created with Draw.io) to represent all entities and their relationships.
- PostgreSQL Schema to create the relational database based on the model.
