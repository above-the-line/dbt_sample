## This is a sample DBT Core project

This project is designed to test implementation of dbt design patterns.


## Architecture 

Use a program like Orbus Infinity and Visio to do an enterprise model of the business.

First, map the business domains: these are the large data categories or logical data components such as "client", "people/staff", "finance", "reference data", "sales", etc. In each of these boxes, list the logical data components that make it up. There should also be ids, categories, metamodel types, etc. (i.e. 03_PPL) 

Second, under those main domain boxes or data categories, list the concrete data entities that comprise it. The entities (i.e. "Position Master") should already have ids (i.e. 03_PPL_empmst) sources, data criticality, privacy class, business owner, commercially sensitive flag, data sensitivity, etc.

Next draw a logical data model of the business, mapping how different entities relate to each other. So you would have your boxes, 03_PPL with arrows "relates to" to 10_WorkHealthSafety, etc. This is the first interconnected contextualised model that builds on top of the card style layouts of the previous two.


## Master Data Management, Governance



## Folder Structure
dbt_sample could be named myCompany_dbt.


dbt_sample
|- macros
|-- quarantine_framework
|-- reconciliation_framework