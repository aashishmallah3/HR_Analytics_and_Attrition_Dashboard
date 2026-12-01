let
    // Set the CsvFilePath parameter in Power BI Desktop via:
    // Home -> Transform data -> Edit parameters -> CsvFilePath
    // Example: C:\Projects\HRAnalyticsPowerBIDashboard\data\HR_Analytics.csv
    Source = Csv.Document(
        File.Contents(CsvFilePath),
        [Delimiter = ",", Columns = 37, Encoding = 65001, QuoteStyle = QuoteStyle.None]
    ),
    #"Promoted Headers" = Table.PromoteHeaders(Source, [PromoteAllScalars = true]),
    #"Changed Type" = Table.TransformColumnTypes(#"Promoted Headers", {
        {"EmpID", type text},
        {"Age", Int64.Type},
        {"AgeGroup", type text},
        {"Attrition", type text},
        {"BusinessTravel", type text},
        {"DailyRate", Int64.Type},
        {"Department", type text},
        {"DistanceFromHome(KM)", Int64.Type},
        {"Education", Int64.Type},
        {"EducationField", type text},
        {"EmployeeCount", Int64.Type},
        {"EmployeeNumber", Int64.Type},
        {"EnvironmentSatisfaction", Int64.Type},
        {"Gender", type text},
        {"JobInvolvement", Int64.Type},
        {"JobLevel", Int64.Type},
        {"JobRole", type text},
        {"JobSatisfaction", Int64.Type},
        {"MaritalStatus", type text},
        {"MonthlyIncome", Int64.Type},
        {"SalarySlab", type text},
        {"HourlyRate", type number},
        {"NumCompaniesWorked", Int64.Type},
        {"Over18", type text},
        {"OverTime", type text},
        {"SalaryHike %", Int64.Type},
        {"PerformanceRating", Int64.Type},
        {"RelationshipSatisfaction", Int64.Type},
        {"StandardWorkingHours", Int64.Type},
        {"StockOptionLevel", Int64.Type},
        {"TotalExperience(Years)", Int64.Type},
        {"TrainingsLastYear", Int64.Type},
        {"WorkLifeBalance", Int64.Type},
        {"YearsatCompany", Int64.Type},
        {"YearsinCurrentRole", Int64.Type},
        {"YearsSincePromotion", Int64.Type},
        {"YearsWithCurrManager", Int64.Type}
    }),
    #"Normalized BusinessTravel" = Table.ReplaceValue(
        #"Changed Type",
        "TravelRarely",
        "Travel_Rarely",
        Replacer.ReplaceValue,
        {"BusinessTravel"}
    ),
    #"Added AgeGroupSort" = Table.AddColumn(
        #"Normalized BusinessTravel",
        "AgeGroupSort",
        each if [AgeGroup] = "18-25" then 1
             else if [AgeGroup] = "26-35" then 2
             else if [AgeGroup] = "36-45" then 3
             else if [AgeGroup] = "46-55" then 4
             else 5,
        Int64.Type
    ),
    #"Added SalarySlabSort" = Table.AddColumn(
        #"Added AgeGroupSort",
        "SalarySlabSort",
        each if [SalarySlab] = "0-3 LPA" then 1
             else if [SalarySlab] = "3-6 LPA" then 2
             else if [SalarySlab] = "6-10 LPA" then 3
             else 4,
        Int64.Type
    )
    // Optional: uncomment below to deduplicate the 16 repeated EmpID rows
    // , #"Deduplicated EmpID" = Table.Distinct(#"Added SalarySlabSort", {"EmpID"})
in
    #"Added SalarySlabSort"
