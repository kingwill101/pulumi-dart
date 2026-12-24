import 'package:pulumi/pulumi.dart' as pulumi;

/// Azure resource type.
enum AzureResourceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueWebsite("Website"),
  valueTrafficManager("TrafficManager");

  static AzureResourceType fromValue(String value) => switch (value) {
    "Website" => .valueWebsite,
    "TrafficManager" => .valueTrafficManager,
    _ => throw ArgumentError('Unknown AzureResourceType value: $value'),
  };
}
