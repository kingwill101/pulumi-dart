import 'package:pulumi/pulumi.dart' as pulumi;

/// The effect of the deny assignment. 'enforced' blocks access, 'audit' logs without blocking.
enum DenyAssignmentEffect(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  enforced("enforced"),
  audit("audit");

  static DenyAssignmentEffect fromValue(String value) => switch (value) {
    "enforced" => .enforced,
    "audit" => .audit,
    _ => throw ArgumentError('Unknown DenyAssignmentEffect value: $value'),
  };
}
