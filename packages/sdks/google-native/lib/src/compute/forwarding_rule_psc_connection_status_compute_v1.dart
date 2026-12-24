import 'package:pulumi/pulumi.dart' as pulumi;

enum ForwardingRulePscConnectionStatusComputeV1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  accepted("ACCEPTED"),
  closed("CLOSED"),
  needsAttention("NEEDS_ATTENTION"),
  pending("PENDING"),
  rejected("REJECTED"),
  statusUnspecified("STATUS_UNSPECIFIED");

  static ForwardingRulePscConnectionStatusComputeV1 fromValue(String value) =>
      switch (value) {
        "ACCEPTED" => .accepted,
        "CLOSED" => .closed,
        "NEEDS_ATTENTION" => .needsAttention,
        "PENDING" => .pending,
        "REJECTED" => .rejected,
        "STATUS_UNSPECIFIED" => .statusUnspecified,
        _ => throw ArgumentError(
          'Unknown ForwardingRulePscConnectionStatusComputeV1 value: $value',
        ),
      };
}
