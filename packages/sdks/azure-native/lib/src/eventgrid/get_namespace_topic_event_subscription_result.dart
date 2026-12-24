// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'delivery_configuration_response.dart';
import 'filters_configuration_response.dart';
import 'system_data_response.dart';

/// Result data returned by getNamespaceTopicEventSubscription.
class const GetNamespaceTopicEventSubscriptionResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Information about the delivery configuration of the event subscription.
  final DeliveryConfigurationResponse? deliveryConfiguration,

  /// The event delivery schema for the event subscription.
  final String? eventDeliverySchema,

  /// Expiration time of the event subscription.
  final String? expirationTimeUtc,

  /// Information about the filter for the event subscription.
  final FiltersConfigurationResponse? filtersConfiguration,

  /// Fully qualified identifier of the resource.
  final String? id,

  /// Name of the resource.
  final String? name,

  /// Provisioning state of the event subscription.
  final String? provisioningState,

  /// The system metadata relating to the Event Grid resource.
  final SystemDataResponse? systemData,

  /// Type of the resource.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'deliveryConfiguration': ?deliveryConfiguration?.toMap(),
      'eventDeliverySchema': ?eventDeliverySchema,
      'expirationTimeUtc': ?expirationTimeUtc,
      'filtersConfiguration': ?filtersConfiguration?.toMap(),
      'id': ?id,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      deliveryConfiguration: pulumi.decodeNullableObject(
        map['deliveryConfiguration'],
        DeliveryConfigurationResponse.fromMap,
      ),
      eventDeliverySchema: pulumi.decodeOptional(
        map['eventDeliverySchema'],
        pulumi.decodeString,
      ),
      expirationTimeUtc: pulumi.decodeOptional(
        map['expirationTimeUtc'],
        pulumi.decodeString,
      ),
      filtersConfiguration: pulumi.decodeNullableObject(
        map['filtersConfiguration'],
        FiltersConfigurationResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
