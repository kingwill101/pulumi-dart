import 'package:pulumi/pulumi.dart' as pulumi;

/// The indicator of whether this is the default gateway.
/// Only one of the attached networks (including the CloudServicesNetwork attachment) for a single machine may be specified as True.
enum DefaultGateway(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueTrue("True"),
  valueFalse("False");

  static DefaultGateway fromValue(String value) => switch (value) {
    "True" => .valueTrue,
    "False" => .valueFalse,
    _ => throw ArgumentError('Unknown DefaultGateway value: $value'),
  };
}
