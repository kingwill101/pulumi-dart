// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datashare_list_share_subscription_synchronization_details_args_doc}
/// Arguments for listShareSubscriptionSynchronizationDetails.
/// {@endtemplate}
/// {@macro pulumi_datashare_list_share_subscription_synchronization_details_args_doc}
class const ListShareSubscriptionSynchronizationDetailsArgs({
  /// The name of the share account.
  required final pulumi.Input<String> accountName,

  /// Filters the results using OData syntax.
  final pulumi.Input<String?>? filter,

  /// Sorts the results using OData syntax.
  final pulumi.Input<String?>? orderby,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the share subscription.
  required final pulumi.Input<String> shareSubscriptionName,

  /// Continuation token
  final pulumi.Input<String?>? skipToken,

  /// Synchronization id
  required final pulumi.Input<String> synchronizationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'filter': ?filter,
      'orderby': ?orderby,
      'resourceGroupName': resourceGroupName,
      'shareSubscriptionName': shareSubscriptionName,
      'skipToken': ?skipToken,
      'synchronizationId': synchronizationId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      filter: pulumi.decodeOptionalInput(map['filter'], pulumi.decodeString),
      orderby: pulumi.decodeOptionalInput(map['orderby'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      shareSubscriptionName: pulumi.decodeInput(
        map['shareSubscriptionName'],
        pulumi.decodeString,
      ),
      skipToken: pulumi.decodeOptionalInput(
        map['skipToken'],
        pulumi.decodeString,
      ),
      synchronizationId: pulumi.decodeInput(
        map['synchronizationId'],
        pulumi.decodeString,
      ),
    );
  }
}
