import 'package:pulumi/pulumi.dart' as pulumi;

/// whether to enable ssl verification
enum EnableSslVerification(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  true_("true"),
  false_("false");

  static EnableSslVerification fromValue(String value) => switch (value) {
    "true" => .true_,
    "false" => .false_,
    _ => throw ArgumentError('Unknown EnableSslVerification value: $value'),
  };
}
