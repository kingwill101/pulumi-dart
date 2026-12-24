import 'package:pulumi/pulumi.dart' as pulumi;

/// The RosettaNet ProcessConfiguration activity type.
enum RosettaNetPipActivityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNotSpecified("NotSpecified"),
  valueInformationDistribution("InformationDistribution"),
  valueBusinessTransaction("BusinessTransaction"),
  valueNotification("Notification"),
  valueQueryResponse("QueryResponse"),
  valueRequestConfirm("RequestConfirm"),
  valueRequestResponse("RequestResponse");

  static RosettaNetPipActivityType fromValue(String value) => switch (value) {
    "NotSpecified" => .valueNotSpecified,
    "InformationDistribution" => .valueInformationDistribution,
    "BusinessTransaction" => .valueBusinessTransaction,
    "Notification" => .valueNotification,
    "QueryResponse" => .valueQueryResponse,
    "RequestConfirm" => .valueRequestConfirm,
    "RequestResponse" => .valueRequestResponse,
    _ => throw ArgumentError('Unknown RosettaNetPipActivityType value: $value'),
  };
}
