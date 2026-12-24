// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_beyondcorp_partnerservices_v1alpha_group_response.dart';
import 'google_cloud_beyondcorp_partnerservices_v1alpha_partner_metadata_response.dart';

/// Result data returned by getPartnerTenant.
class const GetPartnerTenantResult({
  /// Timestamp when the resource was created.
  final String? createTime,

  /// Optional. An arbitrary caller-provided name for the PartnerTenant. Cannot exceed 64 characters.
  final String? displayName,

  /// Optional. Group information for the users enabled to use the partnerTenant. If the group information is not provided then the partnerTenant will be enabled for all users.
  final GoogleCloudBeyondcorpPartnerservicesV1alphaGroupResponse? group,

  /// Unique resource name of the PartnerTenant. The name is ignored when creating PartnerTenant.
  final String? name,

  /// Optional. Metadata provided by the Partner associated with PartnerTenant.
  final GoogleCloudBeyondcorpPartnerservicesV1alphaPartnerMetadataResponse?
  partnerMetadata,

  /// Timestamp when the resource was last modified.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'displayName': ?displayName,
      'group': ?group?.toMap(),
      'name': ?name,
      'partnerMetadata': ?partnerMetadata?.toMap(),
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      group: pulumi.decodeNullableObject(
        map['group'],
        GoogleCloudBeyondcorpPartnerservicesV1alphaGroupResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      partnerMetadata: pulumi.decodeNullableObject(
        map['partnerMetadata'],
        GoogleCloudBeyondcorpPartnerservicesV1alphaPartnerMetadataResponse
            .fromMap,
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
