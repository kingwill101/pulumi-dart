// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dapr_subscription_bulk_subscribe_options.dart';
import 'dapr_subscription_routes.dart';

/// {@template pulumi_app_dapr_subscription_args_doc}
/// The set of arguments for DaprSubscription.
/// {@endtemplate}
/// {@macro pulumi_app_dapr_subscription_args_doc}
class const DaprSubscriptionArgs({
  /// Bulk subscription options
  final pulumi.Input<DaprSubscriptionBulkSubscribeOptions?>? bulkSubscribe,

  /// Deadletter topic name
  final pulumi.Input<String?>? deadLetterTopic,

  /// Name of the Managed Environment.
  required final pulumi.Input<String> environmentName,

  /// Subscription metadata
  final pulumi.Input<Map<String, String>?>? metadata,

  /// Name of the Dapr subscription.
  final pulumi.Input<String?>? name,

  /// Dapr PubSub component name
  final pulumi.Input<String?>? pubsubName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Subscription routes
  final pulumi.Input<DaprSubscriptionRoutes?>? routes,

  /// Application scopes to restrict the subscription to specific apps.
  final pulumi.Input<List<String>?>? scopes,

  /// Topic name
  final pulumi.Input<String?>? topic,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bulkSubscribe':
          ?pulumi.Input.mapOptionalInputValue<
            DaprSubscriptionBulkSubscribeOptions,
            Map<String, dynamic>
          >(bulkSubscribe, (value) => value.toMap()),
      'deadLetterTopic': ?deadLetterTopic,
      'environmentName': environmentName,
      'metadata': ?metadata,
      'name': ?name,
      'pubsubName': ?pubsubName,
      'resourceGroupName': resourceGroupName,
      'routes':
          ?pulumi.Input.mapOptionalInputValue<
            DaprSubscriptionRoutes,
            Map<String, dynamic>
          >(routes, (value) => value.toMap()),
      'scopes': ?scopes,
      'topic': ?topic,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bulkSubscribe: pulumi.decodeOptionalObjectInput(
        map['bulkSubscribe'],
        DaprSubscriptionBulkSubscribeOptions.fromMap,
      ),
      deadLetterTopic: pulumi.decodeOptionalInput(
        map['deadLetterTopic'],
        pulumi.decodeString,
      ),
      environmentName: pulumi.decodeInput(
        map['environmentName'],
        pulumi.decodeString,
      ),
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      pubsubName: pulumi.decodeOptionalInput(
        map['pubsubName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      routes: pulumi.decodeOptionalObjectInput(
        map['routes'],
        DaprSubscriptionRoutes.fromMap,
      ),
      scopes: pulumi.decodeOptionalInput(
        map['scopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      topic: pulumi.decodeOptionalInput(map['topic'], pulumi.decodeString),
    );
  }
}
