import 'package:pulumi/pulumi.dart' as pulumi;

/// This specifies the behavior for the autoReview feature when an access review completes.
enum DefaultDecisionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  approve("Approve"),
  deny("Deny"),
  recommendation("Recommendation");

  static DefaultDecisionType fromValue(String value) => switch (value) {
    "Approve" => .approve,
    "Deny" => .deny,
    "Recommendation" => .recommendation,
    _ => throw ArgumentError('Unknown DefaultDecisionType value: $value'),
  };
}
