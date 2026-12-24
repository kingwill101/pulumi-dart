// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Installed data manager for Agriculture solution detail.
class const SolutionResponse({
  /// Application name of the solution.
  final pulumi.Input<String?>? applicationName,

  /// Marketplace publisher Id.
  final pulumi.Input<String?>? marketPlacePublisherId,

  /// Partner Id.
  final pulumi.Input<String?>? partnerId,

  /// Plan Id.
  final pulumi.Input<String?>? planId,

  /// Saas subscription Id.
  final pulumi.Input<String?>? saasSubscriptionId,

  /// Saas subscription name.
  final pulumi.Input<String?>? saasSubscriptionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationName': ?applicationName,
      'marketPlacePublisherId': ?marketPlacePublisherId,
      'partnerId': ?partnerId,
      'planId': ?planId,
      'saasSubscriptionId': ?saasSubscriptionId,
      'saasSubscriptionName': ?saasSubscriptionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationName: pulumi.decodeOptionalInput(
        map['applicationName'],
        pulumi.decodeString,
      ),
      marketPlacePublisherId: pulumi.decodeOptionalInput(
        map['marketPlacePublisherId'],
        pulumi.decodeString,
      ),
      partnerId: pulumi.decodeOptionalInput(
        map['partnerId'],
        pulumi.decodeString,
      ),
      planId: pulumi.decodeOptionalInput(map['planId'], pulumi.decodeString),
      saasSubscriptionId: pulumi.decodeOptionalInput(
        map['saasSubscriptionId'],
        pulumi.decodeString,
      ),
      saasSubscriptionName: pulumi.decodeOptionalInput(
        map['saasSubscriptionName'],
        pulumi.decodeString,
      ),
    );
  }
}
