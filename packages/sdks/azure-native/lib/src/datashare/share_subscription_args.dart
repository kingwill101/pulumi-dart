// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datashare_share_subscription_args_doc}
/// The set of arguments for ShareSubscription.
/// {@endtemplate}
/// {@macro pulumi_datashare_share_subscription_args_doc}
class const ShareSubscriptionArgs({
  /// The name of the share account.
  required final pulumi.Input<String> accountName,

  /// The expiration date of the share subscription.
  final pulumi.Input<String?>? expirationDate,

  /// The invitation id.
  required final pulumi.Input<String> invitationId,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the shareSubscription.
  final pulumi.Input<String?>? shareSubscriptionName,

  /// Source share location.
  required final pulumi.Input<String> sourceShareLocation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'expirationDate': ?expirationDate,
      'invitationId': invitationId,
      'resourceGroupName': resourceGroupName,
      'shareSubscriptionName': ?shareSubscriptionName,
      'sourceShareLocation': sourceShareLocation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      expirationDate: pulumi.decodeOptionalInput(
        map['expirationDate'],
        pulumi.decodeString,
      ),
      invitationId: pulumi.decodeInput(
        map['invitationId'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      shareSubscriptionName: pulumi.decodeOptionalInput(
        map['shareSubscriptionName'],
        pulumi.decodeString,
      ),
      sourceShareLocation: pulumi.decodeInput(
        map['sourceShareLocation'],
        pulumi.decodeString,
      ),
    );
  }
}
