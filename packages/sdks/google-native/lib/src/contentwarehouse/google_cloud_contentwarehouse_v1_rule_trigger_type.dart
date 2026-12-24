import 'package:pulumi/pulumi.dart' as pulumi;

/// Identifies the trigger type for running the policy.
enum GoogleCloudContentwarehouseV1RuleTriggerType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  unknown("UNKNOWN"),
  onCreate("ON_CREATE"),
  onUpdate("ON_UPDATE"),
  onCreateLink("ON_CREATE_LINK"),
  onDeleteLink("ON_DELETE_LINK");

  static GoogleCloudContentwarehouseV1RuleTriggerType fromValue(String value) =>
      switch (value) {
        "UNKNOWN" => .unknown,
        "ON_CREATE" => .onCreate,
        "ON_UPDATE" => .onUpdate,
        "ON_CREATE_LINK" => .onCreateLink,
        "ON_DELETE_LINK" => .onDeleteLink,
        _ => throw ArgumentError(
          'Unknown GoogleCloudContentwarehouseV1RuleTriggerType value: $value',
        ),
      };
}
