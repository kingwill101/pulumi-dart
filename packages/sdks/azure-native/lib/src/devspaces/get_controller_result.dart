// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sku_response.dart';

/// Result data returned by getController.
class const GetControllerResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// DNS name for accessing DataPlane services
  final String? dataPlaneFqdn,

  /// DNS suffix for public endpoints running in the Azure Dev Spaces Controller.
  final String? hostSuffix,

  /// Fully qualified resource Id for the resource.
  final String? id,

  /// Region where the Azure resource is located.
  final String? location,

  /// The name of the resource.
  final String? name,

  /// Provisioning state of the Azure Dev Spaces Controller.
  final String? provisioningState,

  /// Model representing SKU for Azure Dev Spaces Controller.
  final SkuResponse? sku,

  /// Tags for the Azure resource.
  final Map<String, String>? tags,

  /// DNS of the target container host's API server
  final String? targetContainerHostApiServerFqdn,

  /// Resource ID of the target container host
  final String? targetContainerHostResourceId,

  /// The type of the resource.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'dataPlaneFqdn': ?dataPlaneFqdn,
      'hostSuffix': ?hostSuffix,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'sku': ?sku?.toMap(),
      'tags': ?tags,
      'targetContainerHostApiServerFqdn': ?targetContainerHostApiServerFqdn,
      'targetContainerHostResourceId': ?targetContainerHostResourceId,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      dataPlaneFqdn: pulumi.decodeOptional(
        map['dataPlaneFqdn'],
        pulumi.decodeString,
      ),
      hostSuffix: pulumi.decodeOptional(map['hostSuffix'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeNullableObject(map['sku'], SkuResponse.fromMap),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetContainerHostApiServerFqdn: pulumi.decodeOptional(
        map['targetContainerHostApiServerFqdn'],
        pulumi.decodeString,
      ),
      targetContainerHostResourceId: pulumi.decodeOptional(
        map['targetContainerHostResourceId'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
