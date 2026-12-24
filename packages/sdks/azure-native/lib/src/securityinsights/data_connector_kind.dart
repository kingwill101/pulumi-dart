import 'package:pulumi/pulumi.dart' as pulumi;

/// The data connector kind
enum DataConnectorKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAzureActiveDirectory("AzureActiveDirectory"),
  valueAzureSecurityCenter("AzureSecurityCenter"),
  valueMicrosoftCloudAppSecurity("MicrosoftCloudAppSecurity"),
  valueThreatIntelligence("ThreatIntelligence"),
  valueMicrosoftThreatIntelligence("MicrosoftThreatIntelligence"),
  valuePremiumMicrosoftDefenderForThreatIntelligence(
    "PremiumMicrosoftDefenderForThreatIntelligence",
  ),
  valueOffice365("Office365"),
  valueAmazonWebServicesCloudTrail("AmazonWebServicesCloudTrail"),
  valueAzureAdvancedThreatProtection("AzureAdvancedThreatProtection"),
  valueMicrosoftDefenderAdvancedThreatProtection(
    "MicrosoftDefenderAdvancedThreatProtection",
  ),
  valueRestApiPoller("RestApiPoller");

  static DataConnectorKind fromValue(String value) => switch (value) {
    "AzureActiveDirectory" => .valueAzureActiveDirectory,
    "AzureSecurityCenter" => .valueAzureSecurityCenter,
    "MicrosoftCloudAppSecurity" => .valueMicrosoftCloudAppSecurity,
    "ThreatIntelligence" => .valueThreatIntelligence,
    "MicrosoftThreatIntelligence" => .valueMicrosoftThreatIntelligence,
    "PremiumMicrosoftDefenderForThreatIntelligence" =>
      .valuePremiumMicrosoftDefenderForThreatIntelligence,
    "Office365" => .valueOffice365,
    "AmazonWebServicesCloudTrail" => .valueAmazonWebServicesCloudTrail,
    "AzureAdvancedThreatProtection" => .valueAzureAdvancedThreatProtection,
    "MicrosoftDefenderAdvancedThreatProtection" =>
      .valueMicrosoftDefenderAdvancedThreatProtection,
    "RestApiPoller" => .valueRestApiPoller,
    _ => throw ArgumentError('Unknown DataConnectorKind value: $value'),
  };
}
