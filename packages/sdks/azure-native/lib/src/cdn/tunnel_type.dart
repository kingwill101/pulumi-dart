import 'package:pulumi/pulumi.dart' as pulumi;

/// Protocol this tunnel will use for allowing traffic to backends.
enum TunnelType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueHttpConnect("HttpConnect");

  static TunnelType fromValue(String value) => switch (value) {
    "HttpConnect" => .valueHttpConnect,
    _ => throw ArgumentError('Unknown TunnelType value: $value'),
  };
}
