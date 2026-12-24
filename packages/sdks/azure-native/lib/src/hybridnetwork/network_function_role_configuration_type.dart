import 'package:pulumi/pulumi.dart' as pulumi;

/// Role type.
enum NetworkFunctionRoleConfigurationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUnknown("Unknown"),
  valueVirtualMachine("VirtualMachine");

  static NetworkFunctionRoleConfigurationType fromValue(String value) =>
      switch (value) {
        "Unknown" => .valueUnknown,
        "VirtualMachine" => .valueVirtualMachine,
        _ => throw ArgumentError(
          'Unknown NetworkFunctionRoleConfigurationType value: $value',
        ),
      };
}
