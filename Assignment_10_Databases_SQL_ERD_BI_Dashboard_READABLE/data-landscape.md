# Modern Data Landscape

Relational databases such as PostgreSQL and SQLite organize data into tables with defined columns, primary keys, foreign keys, and constraints. They are a strong fit when the data has clear relationships and the application needs transactions, consistency, reporting, and SQL joins. The Online Repair Shop is a good relational example because customers own devices, repair orders use technicians and parts, and invoices belong to repair orders.

NoSQL databases trade some relational structure for other access patterns. **Document databases** store flexible JSON-like records and fit content, catalogs, profiles, or rapidly evolving schemas. **Key-value databases** provide very fast lookup by key and are commonly used for caching, sessions, feature flags, or simple state. **Graph databases** store nodes and relationships directly and fit highly connected problems such as fraud networks, social relationships, recommendation paths, and dependency analysis.

**Vector databases** are designed to store embeddings - numeric representations of text, images, or other content - and retrieve items by similarity rather than exact key or SQL predicate. They are commonly used in semantic search, retrieval-augmented generation (RAG), recommendations, and AI memory/search patterns.

The choice should follow the workload. Use relational databases when integrity, transactions, and joins dominate; document/key-value stores when flexible or high-speed access patterns dominate; graph databases when relationship traversal is central; and vector databases when semantic similarity over embeddings is the core retrieval need. Many modern systems combine several of these rather than forcing every problem into one database type.
