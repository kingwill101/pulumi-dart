// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_collection_rule_association_proxy_only_resource_response_system_data.dart';
import 'data_collection_rule_association_response_metadata.dart';

/// Result data returned by getDataCollectionRuleAssociation.
class const GetDataCollectionRuleAssociationResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The resource ID of the data collection endpoint that is to be associated.
  final String? dataCollectionEndpointId,

  /// The resource ID of the data collection rule that is to be associated.
  final String? dataCollectionRuleId,

  /// Description of the association.
  final String? description,

  /// Resource entity tag (ETag).
  final String? etag,

  /// Fully qualified ID of the resource.
  final String? id,

  /// Metadata about the resource
  final DataCollectionRuleAssociationResponseMetadata? metadata,

  /// The name of the resource.
  final String? name,

  /// The resource provisioning state.
  final String? provisioningState,

  /// Metadata pertaining to creation and last modification of the resource.
  final DataCollectionRuleAssociationProxyOnlyResourceResponseSystemData?
  systemData,

  /// The type of the resource.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'dataCollectionEndpointId': ?dataCollectionEndpointId,
      'dataCollectionRuleId': ?dataCollectionRuleId,
      'description': ?description,
      'etag': ?etag,
      'id': ?id,
      'metadata': ?metadata?.toMap(),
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
      dataCollectionEndpointId: pulumi.decodeOptional(
        map['dataCollectionEndpointId'],
        pulumi.decodeString,
      ),
      dataCollectionRuleId: pulumi.decodeOptional(
        map['dataCollectionRuleId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      metadata: pulumi.decodeNullableObject(
        map['metadata'],
        DataCollectionRuleAssociationResponseMetadata.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        DataCollectionRuleAssociationProxyOnlyResourceResponseSystemData
            .fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
