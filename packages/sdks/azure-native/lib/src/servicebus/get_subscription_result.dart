// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'message_count_details_response.dart';
import 'sbclient_affine_properties_response.dart';
import 'system_data_response.dart';

/// Result data returned by getSubscription.
class const GetSubscriptionResult({
  /// Last time there was a receive request to this subscription.
  final String? accessedAt,

  /// ISO 8061 timeSpan idle interval after which the topic is automatically deleted. The minimum duration is 5 minutes.
  final String? autoDeleteOnIdle,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Properties specific to client affine subscriptions.
  final SBClientAffinePropertiesResponse? clientAffineProperties,

  /// Message count details
  final MessageCountDetailsResponse? countDetails,

  /// Exact time the message was created.
  final String? createdAt,

  /// Value that indicates whether a subscription has dead letter support on filter evaluation exceptions.
  final bool? deadLetteringOnFilterEvaluationExceptions,

  /// Value that indicates whether a subscription has dead letter support when a message expires.
  final bool? deadLetteringOnMessageExpiration,

  /// ISO 8061 Default message timespan to live value. This is the duration after which the message expires, starting from when the message is sent to Service Bus. This is the default value used when TimeToLive is not set on a message itself.
  final String? defaultMessageTimeToLive,

  /// ISO 8601 timeSpan structure that defines the duration of the duplicate detection history. The default value is 10 minutes.
  final String? duplicateDetectionHistoryTimeWindow,

  /// Value that indicates whether server-side batched operations are enabled.
  final bool? enableBatchedOperations,

  /// Queue/Topic name to forward the Dead Letter message
  final String? forwardDeadLetteredMessagesTo,

  /// Queue/Topic name to forward the messages
  final String? forwardTo,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Value that indicates whether the subscription has an affinity to the client id.
  final bool? isClientAffine,

  /// The geo-location where the resource lives
  final String? location,

  /// ISO 8061 lock duration timespan for the subscription. The default value is 1 minute.
  final String? lockDuration,

  /// Number of maximum deliveries.
  final int? maxDeliveryCount,

  /// Number of messages.
  final double? messageCount,

  /// The name of the resource
  final String? name,

  /// Value indicating if a subscription supports the concept of sessions.
  final bool? requiresSession,

  /// Enumerates the possible values for the status of a messaging entity.
  final String? status,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// The exact time the message was updated.
  final String? updatedAt,

  /// Gets and Sets Metadata of User.
  final String? userMetadata,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessedAt': ?accessedAt,
      'autoDeleteOnIdle': ?autoDeleteOnIdle,
      'azureApiVersion': ?azureApiVersion,
      'clientAffineProperties': ?clientAffineProperties?.toMap(),
      'countDetails': ?countDetails?.toMap(),
      'createdAt': ?createdAt,
      'deadLetteringOnFilterEvaluationExceptions':
          ?deadLetteringOnFilterEvaluationExceptions,
      'deadLetteringOnMessageExpiration': ?deadLetteringOnMessageExpiration,
      'defaultMessageTimeToLive': ?defaultMessageTimeToLive,
      'duplicateDetectionHistoryTimeWindow':
          ?duplicateDetectionHistoryTimeWindow,
      'enableBatchedOperations': ?enableBatchedOperations,
      'forwardDeadLetteredMessagesTo': ?forwardDeadLetteredMessagesTo,
      'forwardTo': ?forwardTo,
      'id': ?id,
      'isClientAffine': ?isClientAffine,
      'location': ?location,
      'lockDuration': ?lockDuration,
      'maxDeliveryCount': ?maxDeliveryCount,
      'messageCount': ?messageCount,
      'name': ?name,
      'requiresSession': ?requiresSession,
      'status': ?status,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
      'updatedAt': ?updatedAt,
      'userMetadata': ?userMetadata,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessedAt: pulumi.decodeOptional(map['accessedAt'], pulumi.decodeString),
      autoDeleteOnIdle: pulumi.decodeOptional(
        map['autoDeleteOnIdle'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      clientAffineProperties: pulumi.decodeNullableObject(
        map['clientAffineProperties'],
        SBClientAffinePropertiesResponse.fromMap,
      ),
      countDetails: pulumi.decodeNullableObject(
        map['countDetails'],
        MessageCountDetailsResponse.fromMap,
      ),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      deadLetteringOnFilterEvaluationExceptions: pulumi.decodeOptional(
        map['deadLetteringOnFilterEvaluationExceptions'],
        pulumi.decodeBool,
      ),
      deadLetteringOnMessageExpiration: pulumi.decodeOptional(
        map['deadLetteringOnMessageExpiration'],
        pulumi.decodeBool,
      ),
      defaultMessageTimeToLive: pulumi.decodeOptional(
        map['defaultMessageTimeToLive'],
        pulumi.decodeString,
      ),
      duplicateDetectionHistoryTimeWindow: pulumi.decodeOptional(
        map['duplicateDetectionHistoryTimeWindow'],
        pulumi.decodeString,
      ),
      enableBatchedOperations: pulumi.decodeOptional(
        map['enableBatchedOperations'],
        pulumi.decodeBool,
      ),
      forwardDeadLetteredMessagesTo: pulumi.decodeOptional(
        map['forwardDeadLetteredMessagesTo'],
        pulumi.decodeString,
      ),
      forwardTo: pulumi.decodeOptional(map['forwardTo'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      isClientAffine: pulumi.decodeOptional(
        map['isClientAffine'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      lockDuration: pulumi.decodeOptional(
        map['lockDuration'],
        pulumi.decodeString,
      ),
      maxDeliveryCount: pulumi.decodeOptional(
        map['maxDeliveryCount'],
        pulumi.decodeInt,
      ),
      messageCount: pulumi.decodeOptional(
        map['messageCount'],
        pulumi.decodeNumber,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      requiresSession: pulumi.decodeOptional(
        map['requiresSession'],
        pulumi.decodeBool,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
      userMetadata: pulumi.decodeOptional(
        map['userMetadata'],
        pulumi.decodeString,
      ),
    );
  }
}
