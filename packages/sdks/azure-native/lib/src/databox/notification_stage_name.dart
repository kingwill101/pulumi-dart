import 'package:pulumi/pulumi.dart' as pulumi;

/// Name of the stage.
enum NotificationStageName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDevicePrepared("DevicePrepared"),
  valueDispatched("Dispatched"),
  valueDelivered("Delivered"),
  valuePickedUp("PickedUp"),
  valueAtAzureDC("AtAzureDC"),
  valueDataCopy("DataCopy"),
  valueCreated("Created"),
  valueShippedToCustomer("ShippedToCustomer");

  static NotificationStageName fromValue(String value) => switch (value) {
    "DevicePrepared" => .valueDevicePrepared,
    "Dispatched" => .valueDispatched,
    "Delivered" => .valueDelivered,
    "PickedUp" => .valuePickedUp,
    "AtAzureDC" => .valueAtAzureDC,
    "DataCopy" => .valueDataCopy,
    "Created" => .valueCreated,
    "ShippedToCustomer" => .valueShippedToCustomer,
    _ => throw ArgumentError('Unknown NotificationStageName value: $value'),
  };
}
