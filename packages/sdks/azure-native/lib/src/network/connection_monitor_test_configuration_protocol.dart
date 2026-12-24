import 'package:pulumi/pulumi.dart' as pulumi;

/// The protocol to use in test evaluation.
enum ConnectionMonitorTestConfigurationProtocol(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  valueTcp("Tcp"),
  valueHttp("Http"),
  valueIcmp("Icmp");

  static ConnectionMonitorTestConfigurationProtocol fromValue(String value) =>
      switch (value) {
        "Tcp" => .valueTcp,
        "Http" => .valueHttp,
        "Icmp" => .valueIcmp,
        _ => throw ArgumentError(
          'Unknown ConnectionMonitorTestConfigurationProtocol value: $value',
        ),
      };
}
