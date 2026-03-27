# **currency** table
A reference table storing standardized information about different currencies, including their identifiers, names, codes, and associated countries. This table is typically used for financial reporting, currency conversion, and multi-currency accounting.

## **Key Columns**
- **CurrencyId**: Primary key (PK) – A unique identifier for each currency, ensuring accurate referencing in financial transactions and reporting.

## **Columns**
- **PrimaryCountry**: The country where the currency is officially issued and used (e.g., "United States" for USD, "European Union" for EUR).
- **CurrencyName**: The full name of the currency (e.g., "US Dollar," "Euro").
- **CurrencyCode**: The standardized three-letter alphabetic code (ISO 4217) representing the currency (e.g., "USD," "EUR").