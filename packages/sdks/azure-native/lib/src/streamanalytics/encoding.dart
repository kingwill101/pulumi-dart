import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the encoding of the incoming data in the case of input and the encoding of outgoing data in the case of output. Required on PUT (CreateOrReplace) requests.
enum Encoding(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUTF8("UTF8");

  static Encoding fromValue(String value) => switch (value) {
    "UTF8" => .valueUTF8,
    _ => throw ArgumentError('Unknown Encoding value: $value'),
  };
}
