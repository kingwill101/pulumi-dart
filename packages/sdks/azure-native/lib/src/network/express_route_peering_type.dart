import 'package:pulumi/pulumi.dart' as pulumi;

/// The peering type.
enum ExpressRoutePeeringType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAzurePublicPeering("AzurePublicPeering"),
  valueAzurePrivatePeering("AzurePrivatePeering"),
  valueMicrosoftPeering("MicrosoftPeering");

  static ExpressRoutePeeringType fromValue(String value) => switch (value) {
    "AzurePublicPeering" => .valueAzurePublicPeering,
    "AzurePrivatePeering" => .valueAzurePrivatePeering,
    "MicrosoftPeering" => .valueMicrosoftPeering,
    _ => throw ArgumentError('Unknown ExpressRoutePeeringType value: $value'),
  };
}
