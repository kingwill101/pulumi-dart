import 'package:pulumi/pulumi.dart' as pulumi;

/// The commitment tier for the next month.
enum TierType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueConsumption("Consumption"),
  valueCommitment100AUHours("Commitment_100AUHours"),
  valueCommitment500AUHours("Commitment_500AUHours"),
  valueCommitment1000AUHours("Commitment_1000AUHours"),
  valueCommitment5000AUHours("Commitment_5000AUHours"),
  valueCommitment10000AUHours("Commitment_10000AUHours"),
  valueCommitment50000AUHours("Commitment_50000AUHours"),
  valueCommitment100000AUHours("Commitment_100000AUHours"),
  valueCommitment500000AUHours("Commitment_500000AUHours");

  static TierType fromValue(String value) => switch (value) {
    "Consumption" => .valueConsumption,
    "Commitment_100AUHours" => .valueCommitment100AUHours,
    "Commitment_500AUHours" => .valueCommitment500AUHours,
    "Commitment_1000AUHours" => .valueCommitment1000AUHours,
    "Commitment_5000AUHours" => .valueCommitment5000AUHours,
    "Commitment_10000AUHours" => .valueCommitment10000AUHours,
    "Commitment_50000AUHours" => .valueCommitment50000AUHours,
    "Commitment_100000AUHours" => .valueCommitment100000AUHours,
    "Commitment_500000AUHours" => .valueCommitment500000AUHours,
    _ => throw ArgumentError('Unknown TierType value: $value'),
  };
}
