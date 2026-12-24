import 'package:pulumi/pulumi.dart' as pulumi;

/// Client incident source. ex : source system name where the incident is created
enum IncidentSource(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  azureDevops("AzureDevops"),
  iCM("ICM"),
  jira("Jira"),
  serviceNow("ServiceNow"),
  other("Other");

  static IncidentSource fromValue(String value) => switch (value) {
    "AzureDevops" => .azureDevops,
    "ICM" => .iCM,
    "Jira" => .jira,
    "ServiceNow" => .serviceNow,
    "Other" => .other,
    _ => throw ArgumentError('Unknown IncidentSource value: $value'),
  };
}
