// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_risk_behavior_behaviors.dart';

/// Result data returned by getZeroTrustRiskBehavior.
class const GetZeroTrustRiskBehaviorResult({
  final String? accountId,

  /// Risk behaviors, keyed by behavior ID.
  final Map<String, GetZeroTrustRiskBehaviorBehaviors>? behaviors,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'behaviors': ?switch (behaviors) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeMapValues<
            GetZeroTrustRiskBehaviorBehaviors,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      behaviors: pulumi.decodeOptional(
        map['behaviors'],
        (value) => pulumi.decodeObjectMap(
          value,
          GetZeroTrustRiskBehaviorBehaviors.fromMap,
        ),
      ),
    );
  }
}
