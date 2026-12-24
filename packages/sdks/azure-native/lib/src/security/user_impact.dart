import 'package:pulumi/pulumi.dart' as pulumi;

/// The user impact of the assessment
enum UserImpact(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueLow("Low"),
  valueModerate("Moderate"),
  valueHigh("High");

  static UserImpact fromValue(String value) => switch (value) {
    "Low" => .valueLow,
    "Moderate" => .valueModerate,
    "High" => .valueHigh,
    _ => throw ArgumentError('Unknown UserImpact value: $value'),
  };
}
