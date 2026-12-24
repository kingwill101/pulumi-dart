import 'package:pulumi/pulumi.dart' as pulumi;

/// The indication of whether this network will or will not perform IP address management and allocate IP addresses when attached.
enum L3NetworkConfigurationIpamEnabled(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueTrue("True"),
  valueFalse("False");

  static L3NetworkConfigurationIpamEnabled fromValue(String value) =>
      switch (value) {
        "True" => .valueTrue,
        "False" => .valueFalse,
        _ => throw ArgumentError(
          'Unknown L3NetworkConfigurationIpamEnabled value: $value',
        ),
      };
}
