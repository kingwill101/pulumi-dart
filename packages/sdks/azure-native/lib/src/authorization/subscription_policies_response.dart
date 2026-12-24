// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Subscription policies.
class const SubscriptionPoliciesResponse({
  /// The subscription location placement ID.
  final pulumi.Input<String?>? locationPlacementId,

  /// The subscription quota ID.
  final pulumi.Input<String?>? quotaId,

  /// The subscription spending limit.
  final pulumi.Input<String?>? spendingLimit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'locationPlacementId': ?locationPlacementId,
      'quotaId': ?quotaId,
      'spendingLimit': ?spendingLimit,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      locationPlacementId: pulumi.decodeOptionalInput(
        map['locationPlacementId'],
        pulumi.decodeString,
      ),
      quotaId: pulumi.decodeOptionalInput(map['quotaId'], pulumi.decodeString),
      spendingLimit: pulumi.decodeOptionalInput(
        map['spendingLimit'],
        pulumi.decodeString,
      ),
    );
  }
}
