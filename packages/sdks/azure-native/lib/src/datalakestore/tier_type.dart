import 'package:pulumi/pulumi.dart' as pulumi;

/// The commitment tier to use for next month.
enum TierType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueConsumption("Consumption"),
  valueCommitment1TB("Commitment_1TB"),
  valueCommitment10TB("Commitment_10TB"),
  valueCommitment100TB("Commitment_100TB"),
  valueCommitment500TB("Commitment_500TB"),
  valueCommitment1PB("Commitment_1PB"),
  valueCommitment5PB("Commitment_5PB");

  static TierType fromValue(String value) => switch (value) {
    "Consumption" => .valueConsumption,
    "Commitment_1TB" => .valueCommitment1TB,
    "Commitment_10TB" => .valueCommitment10TB,
    "Commitment_100TB" => .valueCommitment100TB,
    "Commitment_500TB" => .valueCommitment500TB,
    "Commitment_1PB" => .valueCommitment1PB,
    "Commitment_5PB" => .valueCommitment5PB,
    _ => throw ArgumentError('Unknown TierType value: $value'),
  };
}
