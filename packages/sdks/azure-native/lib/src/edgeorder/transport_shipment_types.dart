import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates Shipment Logistics type that the customer preferred.
enum TransportShipmentTypes(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  customerManaged("CustomerManaged"),
  microsoftManaged("MicrosoftManaged");

  static TransportShipmentTypes fromValue(String value) => switch (value) {
    "CustomerManaged" => .customerManaged,
    "MicrosoftManaged" => .microsoftManaged,
    _ => throw ArgumentError('Unknown TransportShipmentTypes value: $value'),
  };
}
