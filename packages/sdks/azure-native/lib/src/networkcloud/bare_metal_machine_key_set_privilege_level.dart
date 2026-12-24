import 'package:pulumi/pulumi.dart' as pulumi;

/// The access level allowed for the users in this key set.
enum BareMetalMachineKeySetPrivilegeLevel(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueStandard("Standard"),
  valueSuperuser("Superuser");

  static BareMetalMachineKeySetPrivilegeLevel fromValue(String value) =>
      switch (value) {
        "Standard" => .valueStandard,
        "Superuser" => .valueSuperuser,
        _ => throw ArgumentError(
          'Unknown BareMetalMachineKeySetPrivilegeLevel value: $value',
        ),
      };
}
