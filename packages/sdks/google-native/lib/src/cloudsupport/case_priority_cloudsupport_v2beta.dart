import 'package:pulumi/pulumi.dart' as pulumi;

/// The priority of this case.
enum CasePriorityCloudsupportV2beta(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  priorityUnspecified("PRIORITY_UNSPECIFIED"),
  p0("P0"),
  p1("P1"),
  p2("P2"),
  p3("P3"),
  p4("P4");

  static CasePriorityCloudsupportV2beta fromValue(String value) =>
      switch (value) {
        "PRIORITY_UNSPECIFIED" => .priorityUnspecified,
        "P0" => .p0,
        "P1" => .p1,
        "P2" => .p2,
        "P3" => .p3,
        "P4" => .p4,
        _ => throw ArgumentError(
          'Unknown CasePriorityCloudsupportV2beta value: $value',
        ),
      };
}
