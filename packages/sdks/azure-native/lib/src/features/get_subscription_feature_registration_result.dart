// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'subscription_feature_registration_response_properties.dart';

/// Result data returned by getSubscriptionFeatureRegistration.
class const GetSubscriptionFeatureRegistrationResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Azure resource Id.
  final String? id,

  /// Azure resource name.
  final String? name,
  final SubscriptionFeatureRegistrationResponseProperties? properties,

  /// Azure resource type.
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
        SubscriptionFeatureRegistrationResponseProperties.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
