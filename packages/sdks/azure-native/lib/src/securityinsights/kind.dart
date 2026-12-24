import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of the content item we depend on
enum Kind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDataConnector("DataConnector"),
  valueDataType("DataType"),
  valueWorkbook("Workbook"),
  valueWorkbookTemplate("WorkbookTemplate"),
  valuePlaybook("Playbook"),
  valuePlaybookTemplate("PlaybookTemplate"),
  valueAnalyticsRuleTemplate("AnalyticsRuleTemplate"),
  valueAnalyticsRule("AnalyticsRule"),
  valueHuntingQuery("HuntingQuery"),
  valueInvestigationQuery("InvestigationQuery"),
  valueParser("Parser"),
  valueWatchlist("Watchlist"),
  valueWatchlistTemplate("WatchlistTemplate"),
  valueSolution("Solution"),
  valueAzureFunction("AzureFunction"),
  valueLogicAppsCustomConnector("LogicAppsCustomConnector"),
  valueAutomationRule("AutomationRule");

  static Kind fromValue(String value) => switch (value) {
    "DataConnector" => .valueDataConnector,
    "DataType" => .valueDataType,
    "Workbook" => .valueWorkbook,
    "WorkbookTemplate" => .valueWorkbookTemplate,
    "Playbook" => .valuePlaybook,
    "PlaybookTemplate" => .valuePlaybookTemplate,
    "AnalyticsRuleTemplate" => .valueAnalyticsRuleTemplate,
    "AnalyticsRule" => .valueAnalyticsRule,
    "HuntingQuery" => .valueHuntingQuery,
    "InvestigationQuery" => .valueInvestigationQuery,
    "Parser" => .valueParser,
    "Watchlist" => .valueWatchlist,
    "WatchlistTemplate" => .valueWatchlistTemplate,
    "Solution" => .valueSolution,
    "AzureFunction" => .valueAzureFunction,
    "LogicAppsCustomConnector" => .valueLogicAppsCustomConnector,
    "AutomationRule" => .valueAutomationRule,
    _ => throw ArgumentError('Unknown Kind value: $value'),
  };
}
