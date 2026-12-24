import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets the configuration type.
enum ConfigurationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueIISConnectionString("IISConnectionString"),
  valueIISAuthentication("IISAuthentication"),
  valueApacheTomcatContextResource("ApacheTomcatContextResource");

  static ConfigurationType fromValue(String value) => switch (value) {
    "IISConnectionString" => .valueIISConnectionString,
    "IISAuthentication" => .valueIISAuthentication,
    "ApacheTomcatContextResource" => .valueApacheTomcatContextResource,
    _ => throw ArgumentError('Unknown ConfigurationType value: $value'),
  };
}
