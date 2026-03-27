# **ProductManagerPreferredBenchmarkDetails** table
A table storing details about the preferred benchmark for each product managed by a product manager, including the rationale for selection, customization options, and structuring availability.

## **Key Columns**
- **ProductId**: Unique identifier for a product, linking to related product tables (primary key and foreign key).
- **ProductGuid**: Future-proof unique identifier (GUID) for products, planned to replace `ProductId` in future versions.

## **Columns**
- **BenchmarkName**: The name of the benchmark selected by the product manager as the preferred reference for performance comparison.
- **BenchmarkSelectionRationale**: Explanation of why the chosen benchmark was selected (e.g., relevance to the product’s investment strategy, market alignment, or regulatory requirements).
- **CanStrategyBeTailored**: Boolean or categorical flag indicating whether the investment strategy can be adjusted to align with different benchmarks.
- **IsStructuringOffered**: Boolean or categorical flag indicating whether the product manager offers structuring services (e.g., customizing the product to fit specific benchmark requirements).
- **RowHash**: A 64-character alphanumeric hash summarizing the row’s contents, used to detect changes in the record.