// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apigee_v1_subscription_args_doc}
/// The set of arguments for Subscription.
/// {@endtemplate}
/// {@macro pulumi_apigee_v1_subscription_args_doc}
class const SubscriptionArgs({
  /// Name of the API product for which the developer is purchasing a subscription.
  final pulumi.Input<String?>? apiproduct,
  required final pulumi.Input<String> developerId,

  /// Time when the API product subscription ends in milliseconds since epoch.
  final pulumi.Input<String?>? endTime,
  required final pulumi.Input<String> organizationId,

  /// Time when the API product subscription starts in milliseconds since epoch.
  final pulumi.Input<String?>? startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiproduct': ?apiproduct,
      'developerId': developerId,
      'endTime': ?endTime,
      'organizationId': organizationId,
      'startTime': ?startTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiproduct: pulumi.decodeOptionalInput(
        map['apiproduct'],
        pulumi.decodeString,
      ),
      developerId: pulumi.decodeInput(map['developerId'], pulumi.decodeString),
      endTime: pulumi.decodeOptionalInput(map['endTime'], pulumi.decodeString),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
    );
  }
}
