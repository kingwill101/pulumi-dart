import 'package:pulumi/pulumi.dart' as pulumi;

/// The identity type. Set this to 'SystemAssigned' in order to automatically create and assign an Azure Active Directory principal for the resource.
enum SingleServerIdentityProperties(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSystemAssigned("SystemAssigned");

  static SingleServerIdentityProperties fromValue(String value) =>
      switch (value) {
        "SystemAssigned" => .valueSystemAssigned,
        _ => throw ArgumentError(
          'Unknown SingleServerIdentityProperties value: $value',
        ),
      };
}
