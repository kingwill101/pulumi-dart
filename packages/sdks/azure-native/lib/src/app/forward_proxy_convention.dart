import 'package:pulumi/pulumi.dart' as pulumi;

/// The convention used to determine the url of the request made.
enum ForwardProxyConvention(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNoProxy("NoProxy"),
  valueStandard("Standard"),
  valueCustom("Custom");

  static ForwardProxyConvention fromValue(String value) => switch (value) {
    "NoProxy" => .valueNoProxy,
    "Standard" => .valueStandard,
    "Custom" => .valueCustom,
    _ => throw ArgumentError('Unknown ForwardProxyConvention value: $value'),
  };
}
