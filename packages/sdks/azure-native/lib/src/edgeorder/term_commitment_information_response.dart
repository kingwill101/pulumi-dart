// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Term Commitment Information.
class TermCommitmentInformationResponse {
  /// Number of Days Pending for Term Commitment
  final pulumi.Input<int> pendingDaysForTerm;

  /// Term Commitment Type
  final pulumi.Input<String> termCommitmentType;

  /// Term Commitment Duration. Currently Supporting P365D, P1095D
  final pulumi.Input<String> termCommitmentTypeDuration;

  /// Creates a new [TermCommitmentInformationResponse].
  /// [pendingDaysForTerm] Number of Days Pending for Term Commitment
  /// [termCommitmentType] Term Commitment Type
  /// [termCommitmentTypeDuration] Term Commitment Duration. Currently Supporting P365D, P1095D
  new({
    pulumi.Input<int>? pendingDaysForTerm,
    required this.termCommitmentType,
    required this.termCommitmentTypeDuration,
  }) : pendingDaysForTerm = pendingDaysForTerm ?? pulumi.Input.fromValue(0);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'pendingDaysForTerm': pendingDaysForTerm,
      'termCommitmentType': termCommitmentType,
      'termCommitmentTypeDuration': termCommitmentTypeDuration,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pendingDaysForTerm: pulumi.decodeInput(
        map['pendingDaysForTerm'],
        pulumi.decodeInt,
      ),
      termCommitmentType: pulumi.decodeInput(
        map['termCommitmentType'],
        pulumi.decodeString,
      ),
      termCommitmentTypeDuration: pulumi.decodeInput(
        map['termCommitmentTypeDuration'],
        pulumi.decodeString,
      ),
    );
  }
}
