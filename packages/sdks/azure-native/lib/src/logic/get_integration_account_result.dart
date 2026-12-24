// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'integration_account_sku_response.dart';
import 'resource_reference_response.dart';

/// Result data returned by getIntegrationAccount.
class const GetIntegrationAccountResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The resource id.
  final String? id,

  /// The integration service environment.
  final ResourceReferenceResponse? integrationServiceEnvironment,

  /// The resource location.
  final String? location,

  /// Gets the resource name.
  final String? name,

  /// The sku.
  final IntegrationAccountSkuResponse? sku,

  /// The workflow state.
  final String? state,

  /// The resource tags.
  final Map<String, String>? tags,

  /// Gets the resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'integrationServiceEnvironment': ?integrationServiceEnvironment?.toMap(),
      'location': ?location,
      'name': ?name,
      'sku': ?sku?.toMap(),
      'state': ?state,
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
      integrationServiceEnvironment: pulumi.decodeNullableObject(
        map['integrationServiceEnvironment'],
        ResourceReferenceResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      sku: pulumi.decodeNullableObject(
        map['sku'],
        IntegrationAccountSkuResponse.fromMap,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
