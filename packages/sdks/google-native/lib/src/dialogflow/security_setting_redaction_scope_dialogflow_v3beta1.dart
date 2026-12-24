import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the data for which Dialogflow applies redaction. Dialogflow does not redact data that it does not have access to – for example, Cloud logging.
enum SecuritySettingRedactionScopeDialogflowV3beta1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  redactionScopeUnspecified("REDACTION_SCOPE_UNSPECIFIED"),
  redactDiskStorage("REDACT_DISK_STORAGE");

  static SecuritySettingRedactionScopeDialogflowV3beta1 fromValue(
    String value,
  ) => switch (value) {
    "REDACTION_SCOPE_UNSPECIFIED" => .redactionScopeUnspecified,
    "REDACT_DISK_STORAGE" => .redactDiskStorage,
    _ => throw ArgumentError(
      'Unknown SecuritySettingRedactionScopeDialogflowV3beta1 value: $value',
    ),
  };
}
