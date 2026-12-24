// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_addon_pod_identity_association.dart';

/// Result data returned by getAddon.
class const GetAddonResult({
  final String? addonName,

  /// Version of EKS add-on.
  final String? addonVersion,

  /// ARN of the EKS add-on.
  final String? arn,
  final String? clusterName,

  /// Configuration values for the addon with a single JSON string.
  final String? configurationValues,

  /// Date and time in [RFC3339 format](https://tools.ietf.org/html/rfc3339#section-5.8) that the EKS add-on was created.
  final String? createdAt,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Date and time in [RFC3339 format](https://tools.ietf.org/html/rfc3339#section-5.8) that the EKS add-on was updated.
  final String? modifiedAt,

  /// Pod identity association for the EKS add-on.
  final List<GetAddonPodIdentityAssociation>? podIdentityAssociations,
  final String? region,

  /// ARN of IAM role used for EKS add-on. If value is empty -
  /// then add-on uses the IAM role assigned to the EKS Cluster node.
  final String? serviceAccountRoleArn,
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addonName': ?addonName,
      'addonVersion': ?addonVersion,
      'arn': ?arn,
      'clusterName': ?clusterName,
      'configurationValues': ?configurationValues,
      'createdAt': ?createdAt,
      'id': ?id,
      'modifiedAt': ?modifiedAt,
      'podIdentityAssociations': ?switch (podIdentityAssociations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAddonPodIdentityAssociation,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'region': ?region,
      'serviceAccountRoleArn': ?serviceAccountRoleArn,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addonName: pulumi.decodeOptional(map['addonName'], pulumi.decodeString),
      addonVersion: pulumi.decodeOptional(
        map['addonVersion'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      clusterName: pulumi.decodeOptional(
        map['clusterName'],
        pulumi.decodeString,
      ),
      configurationValues: pulumi.decodeOptional(
        map['configurationValues'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      modifiedAt: pulumi.decodeOptional(map['modifiedAt'], pulumi.decodeString),
      podIdentityAssociations: pulumi.decodeOptional(
        map['podIdentityAssociations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAddonPodIdentityAssociation.fromMap,
        ),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      serviceAccountRoleArn: pulumi.decodeOptional(
        map['serviceAccountRoleArn'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
