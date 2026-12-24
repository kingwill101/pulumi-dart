import 'package:pulumi/pulumi.dart' as pulumi;

/// Perimeter type indicator. A single project is allowed to be a member of single regular perimeter, but multiple service perimeter bridges. A project cannot be a included in a perimeter bridge without being included in regular perimeter. For perimeter bridges, restricted/unrestricted service lists as well as access lists must be empty.
enum ServicePerimeterPerimeterTypeAccesscontextmanagerV1beta(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  perimeterTypeRegular("PERIMETER_TYPE_REGULAR"),
  perimeterTypeBridge("PERIMETER_TYPE_BRIDGE");

  static ServicePerimeterPerimeterTypeAccesscontextmanagerV1beta fromValue(
    String value,
  ) => switch (value) {
    "PERIMETER_TYPE_REGULAR" => .perimeterTypeRegular,
    "PERIMETER_TYPE_BRIDGE" => .perimeterTypeBridge,
    _ => throw ArgumentError(
      'Unknown ServicePerimeterPerimeterTypeAccesscontextmanagerV1beta value: $value',
    ),
  };
}
