import 'package:pulumi/pulumi.dart' as pulumi;

enum EnterpriseCrmEventbusStatsDimensionsRetryAttempt(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  unspecified("UNSPECIFIED"),
  final_("FINAL"),
  retryable("RETRYABLE"),
  canceled("CANCELED");

  static EnterpriseCrmEventbusStatsDimensionsRetryAttempt fromValue(
    String value,
  ) => switch (value) {
    "UNSPECIFIED" => .unspecified,
    "FINAL" => .final_,
    "RETRYABLE" => .retryable,
    "CANCELED" => .canceled,
    _ => throw ArgumentError(
      'Unknown EnterpriseCrmEventbusStatsDimensionsRetryAttempt value: $value',
    ),
  };
}
