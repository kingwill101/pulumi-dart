import 'package:pulumi/pulumi.dart' as pulumi;

/// Whether the target is included or excluded from the group.
enum JobTargetGroupMembershipType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueInclude("Include"),
  valueExclude("Exclude");

  static JobTargetGroupMembershipType fromValue(String value) =>
      switch (value) {
        "Include" => .valueInclude,
        "Exclude" => .valueExclude,
        _ => throw ArgumentError(
          'Unknown JobTargetGroupMembershipType value: $value',
        ),
      };
}
