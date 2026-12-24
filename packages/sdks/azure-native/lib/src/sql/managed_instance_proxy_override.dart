import 'package:pulumi/pulumi.dart' as pulumi;

/// Connection type used for connecting to the instance.
enum ManagedInstanceProxyOverride(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueProxy("Proxy"),
  valueRedirect("Redirect"),
  valueDefault("Default");

  static ManagedInstanceProxyOverride fromValue(String value) =>
      switch (value) {
        "Proxy" => .valueProxy,
        "Redirect" => .valueRedirect,
        "Default" => .valueDefault,
        _ => throw ArgumentError(
          'Unknown ManagedInstanceProxyOverride value: $value',
        ),
      };
}
