// Power Query (M) for the BlinkIT Grocery Data workbook.
// Source workbook remains unchanged. Load this query as the fact table.
let
    Source = Excel.Workbook(
        File.Contents("C:\Users\Asus\OneDrive\Desktop\BlinkIT Grocery Sales Analysis\Dataset\BlinkIT Grocery Data (1).xlsx"),
        null,
        true
    ),
    RawSheet = Source{[Item = "BlinkIT Grocery Data", Kind = "Sheet"]}[Data],
    PromotedHeaders = Table.PromoteHeaders(RawSheet, [PromoteAllScalars = true]),
    TypedColumns = Table.TransformColumnTypes(
        PromotedHeaders,
        {
            {"Item Fat Content", type text},
            {"Item Identifier", type text},
            {"Item Type", type text},
            {"Outlet Establishment Year", Int64.Type},
            {"Outlet Identifier", type text},
            {"Outlet Location Type", type text},
            {"Outlet Size", type text},
            {"Outlet Type", type text},
            {"Item Visibility", type number},
            {"Item Weight", type number},
            {"Sales", type number},
            {"Rating", type number}
        },
        "en-US"
    ),
    StandardizedFatContent = Table.TransformColumns(
        TypedColumns,
        {
            {
                "Item Fat Content",
                each
                    if _ = null then null
                    else if List.Contains({"lf", "low fat"}, Text.Lower(Text.Trim(_))) then "Low Fat"
                    else if List.Contains({"reg", "regular"}, Text.Lower(Text.Trim(_))) then "Regular"
                    else Text.Trim(_),
                type text
            }
        }
    ),
    ItemWeightMedians = Table.Group(
        StandardizedFatContent,
        {"Item Identifier"},
        {{"ItemWeightMedian", each List.Median(List.RemoveNulls([Item Weight])), type nullable number}}
    ),
    OverallWeightMedian = List.Median(List.RemoveNulls(StandardizedFatContent[Item Weight])),
    MergedItemMedians = Table.NestedJoin(
        StandardizedFatContent,
        {"Item Identifier"},
        ItemWeightMedians,
        {"Item Identifier"},
        "WeightByItem",
        JoinKind.LeftOuter
    ),
    ExpandedItemMedian = Table.ExpandTableColumn(MergedItemMedians, "WeightByItem", {"ItemWeightMedian"}, {"ItemWeightMedian"}),
    FilledItemWeight = Table.AddColumn(
        ExpandedItemMedian,
        "Item Weight Filled",
        each if [Item Weight] <> null then [Item Weight]
             else if [ItemWeightMedian] <> null then [ItemWeightMedian]
             else OverallWeightMedian,
        type number
    ),
    RemovedWeightHelpers = Table.RemoveColumns(FilledItemWeight, {"Item Weight", "ItemWeightMedian"}),
    RenamedWeight = Table.RenameColumns(RemovedWeightHelpers, {{"Item Weight Filled", "Item Weight"}}),
    ReorderedColumns = Table.ReorderColumns(
        RenamedWeight,
        {
            "Item Fat Content", "Item Identifier", "Item Type", "Outlet Establishment Year",
            "Outlet Identifier", "Outlet Location Type", "Outlet Size", "Outlet Type",
            "Item Visibility", "Item Weight", "Sales", "Rating"
        }
    )
in
    ReorderedColumns
