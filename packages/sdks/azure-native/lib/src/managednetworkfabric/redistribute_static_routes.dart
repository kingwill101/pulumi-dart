import 'package:pulumi/pulumi.dart' as pulumi;

/// Advertise Static Routes. Ex: "True" | "False".
enum RedistributeStaticRoutes(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueTrue("True"),
  valueFalse("False");

  static RedistributeStaticRoutes fromValue(String value) => switch (value) {
    "True" => .valueTrue,
    "False" => .valueFalse,
    _ => throw ArgumentError('Unknown RedistributeStaticRoutes value: $value'),
  };
}
