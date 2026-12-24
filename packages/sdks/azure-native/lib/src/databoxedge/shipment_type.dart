import 'package:pulumi/pulumi.dart' as pulumi;

/// ShipmentType of the order
enum ShipmentType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNotApplicable("NotApplicable"),
  valueShippedToCustomer("ShippedToCustomer"),
  valueSelfPickup("SelfPickup");

  static ShipmentType fromValue(String value) => switch (value) {
    "NotApplicable" => .valueNotApplicable,
    "ShippedToCustomer" => .valueShippedToCustomer,
    "SelfPickup" => .valueSelfPickup,
    _ => throw ArgumentError('Unknown ShipmentType value: $value'),
  };
}
