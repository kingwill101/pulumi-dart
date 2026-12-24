import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents a reviewer's decision for a given review
enum AccessReviewResult(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  approve("Approve"),
  deny("Deny"),
  notReviewed("NotReviewed"),
  dontKnow("DontKnow"),
  notNotified("NotNotified");

  static AccessReviewResult fromValue(String value) => switch (value) {
    "Approve" => .approve,
    "Deny" => .deny,
    "NotReviewed" => .notReviewed,
    "DontKnow" => .dontKnow,
    "NotNotified" => .notNotified,
    _ => throw ArgumentError('Unknown AccessReviewResult value: $value'),
  };
}
