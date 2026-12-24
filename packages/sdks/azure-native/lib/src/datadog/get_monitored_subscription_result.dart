// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'subscription_list_response.dart';

/// Result data returned by getMonitoredSubscription.
class const GetMonitoredSubscriptionResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The id of the monitored subscription resource.
  final String? id,

  /// Name of the monitored subscription resource.
  final String? name,

  /// The request to update subscriptions needed to be monitored by the Datadog monitor resource.
  final SubscriptionListResponse? properties,

  /// The type of the monitored subscription resource.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'name': ?name,
      'properties': ?properties?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      properties: pulumi.decodeNullableObject(
        map['properties'],
        SubscriptionListResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
