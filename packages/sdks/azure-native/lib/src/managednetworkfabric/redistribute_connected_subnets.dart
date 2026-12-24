import 'package:pulumi/pulumi.dart' as pulumi;

/// Advertise Connected Subnets. Ex: "True" | "False".
enum RedistributeConnectedSubnets(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueTrue("True"),
  valueFalse("False");

  static RedistributeConnectedSubnets fromValue(String value) =>
      switch (value) {
        "True" => .valueTrue,
        "False" => .valueFalse,
        _ => throw ArgumentError(
          'Unknown RedistributeConnectedSubnets value: $value',
        ),
      };
}
