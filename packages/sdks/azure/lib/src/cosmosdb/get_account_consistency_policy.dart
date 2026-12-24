// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAccountConsistencyPolicy({
  /// The Consistency Level used by this CosmosDB Account.
  required final pulumi.Input<String> consistencyLevel,

  /// The amount of staleness (in seconds) tolerated when the consistency level is Bounded Staleness.
  required final pulumi.Input<int> maxIntervalInSeconds,

  /// The number of stale requests tolerated when the consistency level is Bounded Staleness.
  required final pulumi.Input<int> maxStalenessPrefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consistencyLevel': consistencyLevel,
      'maxIntervalInSeconds': maxIntervalInSeconds,
      'maxStalenessPrefix': maxStalenessPrefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      consistencyLevel: pulumi.decodeInput(
        map['consistencyLevel'],
        pulumi.decodeString,
      ),
      maxIntervalInSeconds: pulumi.decodeInput(
        map['maxIntervalInSeconds'],
        pulumi.decodeInt,
      ),
      maxStalenessPrefix: pulumi.decodeInput(
        map['maxStalenessPrefix'],
        pulumi.decodeInt,
      ),
    );
  }
}
