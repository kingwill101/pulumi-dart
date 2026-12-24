// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getFunction.
class const GetFunctionResult({
  /// ARN of the function.
  final String? arn,
  final String? functionName,

  /// ID of the newest revision of the function.
  final String? latestRevisionId,
  final String? region,

  /// Current state of the function.
  final String? state,

  /// Reason for the current state.
  final String? stateReason,

  /// Map of tags assigned to the function.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'functionName': ?functionName,
      'latestRevisionId': ?latestRevisionId,
      'region': ?region,
      'state': ?state,
      'stateReason': ?stateReason,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      functionName: pulumi.decodeOptional(
        map['functionName'],
        pulumi.decodeString,
      ),
      latestRevisionId: pulumi.decodeOptional(
        map['latestRevisionId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      stateReason: pulumi.decodeOptional(
        map['stateReason'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
