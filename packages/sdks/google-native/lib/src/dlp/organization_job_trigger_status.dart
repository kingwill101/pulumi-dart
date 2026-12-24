import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. A status for this trigger.
enum OrganizationJobTriggerStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  statusUnspecified("STATUS_UNSPECIFIED"),
  healthy("HEALTHY"),
  paused("PAUSED"),
  cancelled("CANCELLED");

  static OrganizationJobTriggerStatus fromValue(String value) =>
      switch (value) {
        "STATUS_UNSPECIFIED" => .statusUnspecified,
        "HEALTHY" => .healthy,
        "PAUSED" => .paused,
        "CANCELLED" => .cancelled,
        _ => throw ArgumentError(
          'Unknown OrganizationJobTriggerStatus value: $value',
        ),
      };
}
