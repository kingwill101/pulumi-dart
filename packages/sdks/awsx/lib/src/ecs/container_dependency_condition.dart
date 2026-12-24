import 'package:pulumi/pulumi.dart' as pulumi;

enum ContainerDependencyCondition(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  sTART("START"),
  cOMPLETE("COMPLETE"),
  sUCCESS("SUCCESS"),
  hEALTHY("HEALTHY");

  static ContainerDependencyCondition fromValue(String value) =>
      switch (value) {
        "START" => .sTART,
        "COMPLETE" => .cOMPLETE,
        "SUCCESS" => .sUCCESS,
        "HEALTHY" => .hEALTHY,
        _ => throw ArgumentError(
          'Unknown ContainerDependencyCondition value: $value',
        ),
      };
}
