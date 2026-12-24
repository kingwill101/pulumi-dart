// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'money_response.dart';

class const CommitmentResourceStatusCancellationInformationResponse({
  /// An optional amount of CUDs canceled so far in the last 365 days.
  required final pulumi.Input<MoneyResponse> canceledCommitment,

  /// An optional last update time of canceled_commitment. RFC3339 text format.
  required final pulumi.Input<String> canceledCommitmentLastUpdatedTimestamp,

  /// An optional,the cancellation cap for how much commitments can be canceled in a rolling 365 per billing account.
  required final pulumi.Input<MoneyResponse> cancellationCap,

  /// An optional, cancellation fee.
  required final pulumi.Input<MoneyResponse> cancellationFee,

  /// An optional, cancellation fee expiration time. RFC3339 text format.
  required final pulumi.Input<String> cancellationFeeExpirationTimestamp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'canceledCommitment':
          pulumi.Input.mapInputValue<MoneyResponse, Map<String, dynamic>>(
            canceledCommitment,
            (value) => value.toMap(),
          ),
      'canceledCommitmentLastUpdatedTimestamp':
          canceledCommitmentLastUpdatedTimestamp,
      'cancellationCap':
          pulumi.Input.mapInputValue<MoneyResponse, Map<String, dynamic>>(
            cancellationCap,
            (value) => value.toMap(),
          ),
      'cancellationFee':
          pulumi.Input.mapInputValue<MoneyResponse, Map<String, dynamic>>(
            cancellationFee,
            (value) => value.toMap(),
          ),
      'cancellationFeeExpirationTimestamp': cancellationFeeExpirationTimestamp,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      canceledCommitment: pulumi.decodeObjectInput(
        map['canceledCommitment'],
        MoneyResponse.fromMap,
      ),
      canceledCommitmentLastUpdatedTimestamp: pulumi.decodeInput(
        map['canceledCommitmentLastUpdatedTimestamp'],
        pulumi.decodeString,
      ),
      cancellationCap: pulumi.decodeObjectInput(
        map['cancellationCap'],
        MoneyResponse.fromMap,
      ),
      cancellationFee: pulumi.decodeObjectInput(
        map['cancellationFee'],
        MoneyResponse.fromMap,
      ),
      cancellationFeeExpirationTimestamp: pulumi.decodeInput(
        map['cancellationFeeExpirationTimestamp'],
        pulumi.decodeString,
      ),
    );
  }
}
