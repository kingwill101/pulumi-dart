import 'package:pulumi/pulumi.dart' as pulumi;

/// Additional Patch to be enable or enabled on the SQL Virtual Machine.
enum AdditionalVmPatch(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  notSet("NotSet"),
  microsoftUpdate("MicrosoftUpdate");

  static AdditionalVmPatch fromValue(String value) => switch (value) {
    "NotSet" => .notSet,
    "MicrosoftUpdate" => .microsoftUpdate,
    _ => throw ArgumentError('Unknown AdditionalVmPatch value: $value'),
  };
}
