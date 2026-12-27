## Zadatak 1.3

1. Da li je test prošao ili dobio WARN?
    * Test je dobio WARN oznaku umjesto ERROR.
2. Da li je dbt nastavio izvršavanje?
    * Da, dbt je nastavio da izvršava ostale upite. 
3. Koja je razlika u ponašanju kada se ukloni severity: warn?
    * Test će po default-u da prikaže ERROR, a downstream modeli će biti preskočeni (SKIP).


## Zadatak 2.3

* Promjena preko **--vars** nije uticala na vrijednost zapisanu u dbt_project.yml već samo na materijalizaciju modela u DataBricks-u.