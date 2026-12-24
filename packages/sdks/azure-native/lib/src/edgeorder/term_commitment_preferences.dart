// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Term Commitment preference received from customer.
class const TermCommitmentPreferences({
  /// Customer preferred Term Duration.
  final pulumi.Input<String?>? preferredTermCommitmentDuration,

  /// Term Commitment Type
  required final pulumi.Input<dynamic> preferredTermCommitmentType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'preferredTermCommitmentDuration': ?preferredTermCommitmentDuration,
      'preferredTermCommitmentType': preferredTermCommitmentType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      preferredTermCommitmentDuration: pulumi.decodeOptionalInput(
        map['preferredTermCommitmentDuration'],
        pulumi.decodeString,
      ),
      preferredTermCommitmentType: pulumi.decodeInput(
        map['preferredTermCommitmentType'],
        (value) => value,
      ),
    );
  }
}
