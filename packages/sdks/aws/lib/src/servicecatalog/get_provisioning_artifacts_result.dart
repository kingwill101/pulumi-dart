// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_provisioning_artifacts_provisioning_artifact_detail.dart';

/// Result data returned by getProvisioningArtifacts.
class const GetProvisioningArtifactsResult({
  final String? acceptLanguage,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? productId,

  /// List with information about the provisioning artifacts. See details below.
  final List<GetProvisioningArtifactsProvisioningArtifactDetail>?
  provisioningArtifactDetails,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceptLanguage': ?acceptLanguage,
      'id': ?id,
      'productId': ?productId,
      'provisioningArtifactDetails': ?switch (provisioningArtifactDetails) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetProvisioningArtifactsProvisioningArtifactDetail,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceptLanguage: pulumi.decodeOptional(
        map['acceptLanguage'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      productId: pulumi.decodeOptional(map['productId'], pulumi.decodeString),
      provisioningArtifactDetails: pulumi.decodeOptional(
        map['provisioningArtifactDetails'],
        (value) => pulumi.decodeObjectList(
          value,
          GetProvisioningArtifactsProvisioningArtifactDetail.fromMap,
        ),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
