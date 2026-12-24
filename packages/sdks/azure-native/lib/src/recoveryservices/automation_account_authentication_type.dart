import 'package:pulumi/pulumi.dart' as pulumi;

/// A value indicating the type authentication to use for automation Account.
enum AutomationAccountAuthenticationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueRunAsAccount("RunAsAccount"),
  valueSystemAssignedIdentity("SystemAssignedIdentity");

  static AutomationAccountAuthenticationType fromValue(String value) =>
      switch (value) {
        "RunAsAccount" => .valueRunAsAccount,
        "SystemAssignedIdentity" => .valueSystemAssignedIdentity,
        _ => throw ArgumentError(
          'Unknown AutomationAccountAuthenticationType value: $value',
        ),
      };
}
