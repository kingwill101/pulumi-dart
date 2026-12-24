// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Solution resource properties.
class const SolutionPropertiesResponse({
  /// SaaS application Marketplace Publisher Id.
  required final pulumi.Input<String> marketplacePublisherId,

  /// SaaS application Offer Id.
  required final pulumi.Input<String> offerId,

  /// Partner Id of the Solution.
  required final pulumi.Input<String> partnerId,

  /// SaaS application Plan Id.
  required final pulumi.Input<String> planId,

  /// Role Assignment Id.
  final pulumi.Input<String?>? roleAssignmentId,

  /// SaaS subscriptionId of the installed SaaS application.
  required final pulumi.Input<String> saasSubscriptionId,

  /// SaaS subscription name of the installed SaaS application.
  required final pulumi.Input<String> saasSubscriptionName,

  /// SaaS application Term Id.
  required final pulumi.Input<String> termId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'marketplacePublisherId': marketplacePublisherId,
      'offerId': offerId,
      'partnerId': partnerId,
      'planId': planId,
      'roleAssignmentId': ?roleAssignmentId,
      'saasSubscriptionId': saasSubscriptionId,
      'saasSubscriptionName': saasSubscriptionName,
      'termId': termId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      marketplacePublisherId: pulumi.decodeInput(
        map['marketplacePublisherId'],
        pulumi.decodeString,
      ),
      offerId: pulumi.decodeInput(map['offerId'], pulumi.decodeString),
      partnerId: pulumi.decodeInput(map['partnerId'], pulumi.decodeString),
      planId: pulumi.decodeInput(map['planId'], pulumi.decodeString),
      roleAssignmentId: pulumi.decodeOptionalInput(
        map['roleAssignmentId'],
        pulumi.decodeString,
      ),
      saasSubscriptionId: pulumi.decodeInput(
        map['saasSubscriptionId'],
        pulumi.decodeString,
      ),
      saasSubscriptionName: pulumi.decodeInput(
        map['saasSubscriptionName'],
        pulumi.decodeString,
      ),
      termId: pulumi.decodeInput(map['termId'], pulumi.decodeString),
    );
  }
}
