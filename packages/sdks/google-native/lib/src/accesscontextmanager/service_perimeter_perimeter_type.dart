import 'package:pulumi/pulumi.dart' as pulumi;

/// Perimeter type indicator. A single project or VPC network is allowed to be a member of single regular perimeter, but multiple service perimeter bridges. A project cannot be a included in a perimeter bridge without being included in regular perimeter. For perimeter bridges, the restricted service list as well as access level lists must be empty.
enum ServicePerimeterPerimeterType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  perimeterTypeRegular("PERIMETER_TYPE_REGULAR"),
  perimeterTypeBridge("PERIMETER_TYPE_BRIDGE");

  static ServicePerimeterPerimeterType fromValue(String value) =>
      switch (value) {
        "PERIMETER_TYPE_REGULAR" => .perimeterTypeRegular,
        "PERIMETER_TYPE_BRIDGE" => .perimeterTypeBridge,
        _ => throw ArgumentError(
          'Unknown ServicePerimeterPerimeterType value: $value',
        ),
      };
}
