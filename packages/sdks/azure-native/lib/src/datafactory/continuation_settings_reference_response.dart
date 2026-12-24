// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Continuation settings for execute data flow activity.
class const ContinuationSettingsReferenceResponse({
  /// Continuation TTL in minutes.
  final pulumi.Input<dynamic>? continuationTtlInMinutes,

  /// Customized checkpoint key.
  final pulumi.Input<dynamic>? customizedCheckpointKey,

  /// Idle condition.
  final pulumi.Input<dynamic>? idleCondition,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'continuationTtlInMinutes': ?continuationTtlInMinutes,
      'customizedCheckpointKey': ?customizedCheckpointKey,
      'idleCondition': ?idleCondition,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      continuationTtlInMinutes: pulumi.decodeOptionalInput(
        map['continuationTtlInMinutes'],
        (value) => value,
      ),
      customizedCheckpointKey: pulumi.decodeOptionalInput(
        map['customizedCheckpointKey'],
        (value) => value,
      ),
      idleCondition: pulumi.decodeOptionalInput(
        map['idleCondition'],
        (value) => value,
      ),
    );
  }
}
