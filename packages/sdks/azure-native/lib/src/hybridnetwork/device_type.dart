import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the device.
enum DeviceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUnknown("Unknown"),
  valueAzureStackEdge("AzureStackEdge");

  static DeviceType fromValue(String value) => switch (value) {
    "Unknown" => .valueUnknown,
    "AzureStackEdge" => .valueAzureStackEdge,
    _ => throw ArgumentError('Unknown DeviceType value: $value'),
  };
}
