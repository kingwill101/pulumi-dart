// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datashare_list_share_subscription_synchronizations_args_doc}
/// Arguments for listShareSubscriptionSynchronizations.
/// {@endtemplate}
/// {@macro pulumi_datashare_list_share_subscription_synchronizations_args_doc}
class const ListShareSubscriptionSynchronizationsArgs({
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
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'filter': ?filter,
      'orderby': ?orderby,
      'resourceGroupName': resourceGroupName,
      'shareSubscriptionName': shareSubscriptionName,
      'skipToken': ?skipToken,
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
    );
  }
}
