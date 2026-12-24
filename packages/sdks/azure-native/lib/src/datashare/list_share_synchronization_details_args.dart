// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datashare_list_share_synchronization_details_args_doc}
/// Arguments for listShareSynchronizationDetails.
/// {@endtemplate}
/// {@macro pulumi_datashare_list_share_synchronization_details_args_doc}
class const ListShareSynchronizationDetailsArgs({
  /// The name of the share account.
  required final pulumi.Input<String> accountName,

  /// Email of the user who created the synchronization
  final pulumi.Input<String?>? consumerEmail,

  /// Name of the user who created the synchronization
  final pulumi.Input<String?>? consumerName,

  /// Tenant name of the consumer who created the synchronization
  final pulumi.Input<String?>? consumerTenantName,

  /// synchronization duration
  final pulumi.Input<int?>? durationMs,

  /// End time of synchronization
  final pulumi.Input<String?>? endTime,

  /// Filters the results using OData syntax.
  final pulumi.Input<String?>? filter,

  /// message of synchronization
  final pulumi.Input<String?>? message,

  /// Sorts the results using OData syntax.
  final pulumi.Input<String?>? orderby,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the share.
  required final pulumi.Input<String> shareName,

  /// Continuation token
  final pulumi.Input<String?>? skipToken,

  /// start time of synchronization
  final pulumi.Input<String?>? startTime,

  /// Raw Status
  final pulumi.Input<String?>? status,

  /// Synchronization id
  final pulumi.Input<String?>? synchronizationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'consumerEmail': ?consumerEmail,
      'consumerName': ?consumerName,
      'consumerTenantName': ?consumerTenantName,
      'durationMs': ?durationMs,
      'endTime': ?endTime,
      'filter': ?filter,
      'message': ?message,
      'orderby': ?orderby,
      'resourceGroupName': resourceGroupName,
      'shareName': shareName,
      'skipToken': ?skipToken,
      'startTime': ?startTime,
      'status': ?status,
      'synchronizationId': ?synchronizationId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      consumerEmail: pulumi.decodeOptionalInput(
        map['consumerEmail'],
        pulumi.decodeString,
      ),
      consumerName: pulumi.decodeOptionalInput(
        map['consumerName'],
        pulumi.decodeString,
      ),
      consumerTenantName: pulumi.decodeOptionalInput(
        map['consumerTenantName'],
        pulumi.decodeString,
      ),
      durationMs: pulumi.decodeOptionalInput(
        map['durationMs'],
        pulumi.decodeInt,
      ),
      endTime: pulumi.decodeOptionalInput(map['endTime'], pulumi.decodeString),
      filter: pulumi.decodeOptionalInput(map['filter'], pulumi.decodeString),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
      orderby: pulumi.decodeOptionalInput(map['orderby'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      shareName: pulumi.decodeInput(map['shareName'], pulumi.decodeString),
      skipToken: pulumi.decodeOptionalInput(
        map['skipToken'],
        pulumi.decodeString,
      ),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      synchronizationId: pulumi.decodeOptionalInput(
        map['synchronizationId'],
        pulumi.decodeString,
      ),
    );
  }
}
