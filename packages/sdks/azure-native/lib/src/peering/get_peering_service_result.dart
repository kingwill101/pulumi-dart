// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'log_analytics_workspace_properties_response.dart';
import 'peering_service_sku_response.dart';

/// Result data returned by getPeeringService.
class const GetPeeringServiceResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The ID of the resource.
  final String? id,

  /// The location of the resource.
  final String? location,

  /// The Log Analytics Workspace Properties
  final LogAnalyticsWorkspacePropertiesResponse?
  logAnalyticsWorkspaceProperties,

  /// The name of the resource.
  final String? name,

  /// The location (state/province) of the customer.
  final String? peeringServiceLocation,

  /// The name of the service provider.
  final String? peeringServiceProvider,

  /// The backup peering (Microsoft/service provider) location to be used for customer traffic.
  final String? providerBackupPeeringLocation,

  /// The primary peering (Microsoft/service provider) location to be used for customer traffic.
  final String? providerPrimaryPeeringLocation,

  /// The provisioning state of the resource.
  final String? provisioningState,

  /// The SKU that defines the type of the peering service.
  final PeeringServiceSkuResponse? sku,

  /// The resource tags.
  final Map<String, String>? tags,

  /// The type of the resource.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'location': ?location,
      'logAnalyticsWorkspaceProperties': ?logAnalyticsWorkspaceProperties
          ?.toMap(),
      'name': ?name,
      'peeringServiceLocation': ?peeringServiceLocation,
      'peeringServiceProvider': ?peeringServiceProvider,
      'providerBackupPeeringLocation': ?providerBackupPeeringLocation,
      'providerPrimaryPeeringLocation': ?providerPrimaryPeeringLocation,
      'provisioningState': ?provisioningState,
      'sku': ?sku?.toMap(),
      'tags': ?tags,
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
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      logAnalyticsWorkspaceProperties: pulumi.decodeNullableObject(
        map['logAnalyticsWorkspaceProperties'],
        LogAnalyticsWorkspacePropertiesResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      peeringServiceLocation: pulumi.decodeOptional(
        map['peeringServiceLocation'],
        pulumi.decodeString,
      ),
      peeringServiceProvider: pulumi.decodeOptional(
        map['peeringServiceProvider'],
        pulumi.decodeString,
      ),
      providerBackupPeeringLocation: pulumi.decodeOptional(
        map['providerBackupPeeringLocation'],
        pulumi.decodeString,
      ),
      providerPrimaryPeeringLocation: pulumi.decodeOptional(
        map['providerPrimaryPeeringLocation'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeNullableObject(
        map['sku'],
        PeeringServiceSkuResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
