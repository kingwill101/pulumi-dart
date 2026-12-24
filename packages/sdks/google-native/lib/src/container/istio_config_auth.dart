import 'package:pulumi/pulumi.dart' as pulumi;

/// The specified Istio auth mode, either none, or mutual TLS.
enum IstioConfigAuth(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  authNone("AUTH_NONE"),
  authMutualTls("AUTH_MUTUAL_TLS");

  static IstioConfigAuth fromValue(String value) => switch (value) {
    "AUTH_NONE" => .authNone,
    "AUTH_MUTUAL_TLS" => .authMutualTls,
    _ => throw ArgumentError('Unknown IstioConfigAuth value: $value'),
  };
}
