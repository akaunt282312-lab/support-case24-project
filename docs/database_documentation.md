# Деректер базасының құжаттамасы

## Құрылымы
База 3-қалыпты формаға (3NF) сәйкес жобаланған:
- **Анықтамалық кестелер:** `departments`, `working_hours`, `companies`, `customers`, `agents`, `ticket_categories`, `priorities`, `service_level_agreements`.
- **Жұмыс және тарих кестелері:** `tickets`, `ticket_assignments`, `ticket_messages`, `ticket_status_history`, `escalation_history`, `ticket_resolutions`, `feedback`.

## Тұтастық және шектеулер
- Кестелер арасындағы байланыстар `PRIMARY KEY` және `FOREIGN KEY` (`REFERENCES`) арқылы бекітілген.
- Қате деректер кірмеуі үшін `CHECK` (мысалы, баға 1–5 аралығында, уақыт реті бұзылмауы), `UNIQUE` (бірегей кодтар, email, атаулар) және `DEFAULT` шектеулері қолданылған.