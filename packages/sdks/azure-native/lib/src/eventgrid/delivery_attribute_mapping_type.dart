import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of the delivery attribute or header name.
enum DeliveryAttributeMappingType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueStatic("Static"),
  valueDynamic("Dynamic");

  static DeliveryAttributeMappingType fromValue(String value) =>
      switch (value) {
        "Static" => .valueStatic,
        "Dynamic" => .valueDynamic,
        _ => throw ArgumentError(
          'Unknown DeliveryAttributeMappingType value: $value',
        ),
      };
}
