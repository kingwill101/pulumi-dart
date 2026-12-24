import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes the override action to be applied when rule matches.
enum ActionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  allow("Allow"),
  block("Block"),
  log("Log"),
  redirect("Redirect"),
  anomalyScoring("AnomalyScoring"),
  jSChallenge("JSChallenge"),
  cAPTCHA("CAPTCHA");

  static ActionType fromValue(String value) => switch (value) {
    "Allow" => .allow,
    "Block" => .block,
    "Log" => .log,
    "Redirect" => .redirect,
    "AnomalyScoring" => .anomalyScoring,
    "JSChallenge" => .jSChallenge,
    "CAPTCHA" => .cAPTCHA,
    _ => throw ArgumentError('Unknown ActionType value: $value'),
  };
}
