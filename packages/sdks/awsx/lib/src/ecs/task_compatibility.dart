import 'package:pulumi/pulumi.dart' as pulumi;

enum TaskCompatibility(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  fARGATE("FARGATE"),
  mANAGEDINSTANCES("MANAGED_INSTANCES"),
  eC2("EC2");

  static TaskCompatibility fromValue(String value) => switch (value) {
    "FARGATE" => .fARGATE,
    "MANAGED_INSTANCES" => .mANAGEDINSTANCES,
    "EC2" => .eC2,
    _ => throw ArgumentError('Unknown TaskCompatibility value: $value'),
  };
}
