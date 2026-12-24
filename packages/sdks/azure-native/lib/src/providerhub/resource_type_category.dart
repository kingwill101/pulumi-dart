import 'package:pulumi/pulumi.dart' as pulumi;

/// The category.
enum ResourceTypeCategory(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("None"),
  freeForm("FreeForm"),
  internal("Internal"),
  pureProxy("PureProxy");

  static ResourceTypeCategory fromValue(String value) => switch (value) {
    "None" => .none,
    "FreeForm" => .freeForm,
    "Internal" => .internal,
    "PureProxy" => .pureProxy,
    _ => throw ArgumentError('Unknown ResourceTypeCategory value: $value'),
  };
}
