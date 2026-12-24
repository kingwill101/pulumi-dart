import 'package:pulumi/pulumi.dart' as pulumi;

enum ServiceClientOptionsType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  notSpecified("NotSpecified"),
  disableAutomaticDecompression("DisableAutomaticDecompression");

  static ServiceClientOptionsType fromValue(String value) => switch (value) {
    "NotSpecified" => .notSpecified,
    "DisableAutomaticDecompression" => .disableAutomaticDecompression,
    _ => throw ArgumentError('Unknown ServiceClientOptionsType value: $value'),
  };
}
