// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'relationship_metadata_response.dart';
import 'relationship_origin_information_response.dart';

/// ServiceGroupMember relationship properties.
class const ServiceGroupMemberRelationshipPropertiesResponse({
  /// Metadata about the relationship.
  required final pulumi.Input<RelationshipMetadataResponse> metadata,

  /// Information about the origin of the relationship.
  required final pulumi.Input<RelationshipOriginInformationResponse>
  originInformation,

  /// The provisioning state of the relationship.
  required final pulumi.Input<String> provisioningState,

  /// The relationship source resource id.
  required final pulumi.Input<String> sourceId,

  /// The relationship target resource id.
  required final pulumi.Input<String> targetId,

  /// The relationship target tenant id.
  final pulumi.Input<String?>? targetTenant,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metadata':
          pulumi.Input.mapInputValue<
            RelationshipMetadataResponse,
            Map<String, dynamic>
          >(metadata, (value) => value.toMap()),
      'originInformation':
          pulumi.Input.mapInputValue<
            RelationshipOriginInformationResponse,
            Map<String, dynamic>
          >(originInformation, (value) => value.toMap()),
      'provisioningState': provisioningState,
      'sourceId': sourceId,
      'targetId': targetId,
      'targetTenant': ?targetTenant,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metadata: pulumi.decodeObjectInput(
        map['metadata'],
        RelationshipMetadataResponse.fromMap,
      ),
      originInformation: pulumi.decodeObjectInput(
        map['originInformation'],
        RelationshipOriginInformationResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      sourceId: pulumi.decodeInput(map['sourceId'], pulumi.decodeString),
      targetId: pulumi.decodeInput(map['targetId'], pulumi.decodeString),
      targetTenant: pulumi.decodeOptionalInput(
        map['targetTenant'],
        pulumi.decodeString,
      ),
    );
  }
}
