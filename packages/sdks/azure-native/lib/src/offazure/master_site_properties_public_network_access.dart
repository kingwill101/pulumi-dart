import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets the state of public network access.
enum MasterSitePropertiesPublicNetworkAccess(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  notSpecified("NotSpecified"),
  enabled("Enabled"),
  disabled("Disabled");

  static MasterSitePropertiesPublicNetworkAccess fromValue(String value) =>
      switch (value) {
        "NotSpecified" => .notSpecified,
        "Enabled" => .enabled,
        "Disabled" => .disabled,
        _ => throw ArgumentError(
          'Unknown MasterSitePropertiesPublicNetworkAccess value: $value',
        ),
      };
}
