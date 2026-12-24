import 'package:pulumi/pulumi.dart' as pulumi;

/// The workload type of the subscription. It can be either Production or DevTest.
enum Workload(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueProduction("Production"),
  valueDevTest("DevTest");

  static Workload fromValue(String value) => switch (value) {
    "Production" => .valueProduction,
    "DevTest" => .valueDevTest,
    _ => throw ArgumentError('Unknown Workload value: $value'),
  };
}
