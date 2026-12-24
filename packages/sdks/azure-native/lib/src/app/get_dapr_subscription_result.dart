// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dapr_subscription_bulk_subscribe_options_response.dart';
import 'dapr_subscription_routes_response.dart';
import 'system_data_response.dart';

/// Result data returned by getDaprSubscription.
class const GetDaprSubscriptionResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Bulk subscription options
  final DaprSubscriptionBulkSubscribeOptionsResponse? bulkSubscribe,

  /// Deadletter topic name
  final String? deadLetterTopic,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Subscription metadata
  final Map<String, String>? metadata,

  /// The name of the resource
  final String? name,

  /// Dapr PubSub component name
  final String? pubsubName,

  /// Subscription routes
  final DaprSubscriptionRoutesResponse? routes,

  /// Application scopes to restrict the subscription to specific apps.
  final List<String>? scopes,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Topic name
  final String? topic,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'bulkSubscribe': ?bulkSubscribe?.toMap(),
      'deadLetterTopic': ?deadLetterTopic,
      'id': ?id,
      'metadata': ?metadata,
      'name': ?name,
      'pubsubName': ?pubsubName,
      'routes': ?routes?.toMap(),
      'scopes': ?scopes,
      'systemData': ?systemData?.toMap(),
      'topic': ?topic,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      bulkSubscribe: pulumi.decodeNullableObject(
        map['bulkSubscribe'],
        DaprSubscriptionBulkSubscribeOptionsResponse.fromMap,
      ),
      deadLetterTopic: pulumi.decodeOptional(
        map['deadLetterTopic'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      metadata: pulumi.decodeOptional(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      pubsubName: pulumi.decodeOptional(map['pubsubName'], pulumi.decodeString),
      routes: pulumi.decodeNullableObject(
        map['routes'],
        DaprSubscriptionRoutesResponse.fromMap,
      ),
      scopes: pulumi.decodeOptional(
        map['scopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      topic: pulumi.decodeOptional(map['topic'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
