import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates Shipment Logistics type that the customer preferred.
enum TransportShipmentTypes(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueCustomerManaged("CustomerManaged"),
  valueMicrosoftManaged("MicrosoftManaged");

  static TransportShipmentTypes fromValue(String value) => switch (value) {
    "CustomerManaged" => .valueCustomerManaged,
    "MicrosoftManaged" => .valueMicrosoftManaged,
    _ => throw ArgumentError('Unknown TransportShipmentTypes value: $value'),
  };
}
