import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates if the permissions for the script caller are kept following completion of the script.
enum PrincipalPermissionsAction(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueRetainPermissionOnScriptCompletion("RetainPermissionOnScriptCompletion"),
  valueRemovePermissionOnScriptCompletion("RemovePermissionOnScriptCompletion");

  static PrincipalPermissionsAction fromValue(String value) => switch (value) {
    "RetainPermissionOnScriptCompletion" =>
      .valueRetainPermissionOnScriptCompletion,
    "RemovePermissionOnScriptCompletion" =>
      .valueRemovePermissionOnScriptCompletion,
    _ => throw ArgumentError(
      'Unknown PrincipalPermissionsAction value: $value',
    ),
  };
}
