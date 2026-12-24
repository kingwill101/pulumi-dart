// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_regional_secrets_secret_customer_managed_encryption.dart';
import 'get_regional_secrets_secret_policy_member.dart';
import 'get_regional_secrets_secret_rotation.dart';
import 'get_regional_secrets_secret_topic.dart';

class const GetRegionalSecretsSecret({
  /// Custom metadata about the regional secret.
  required final pulumi.Input<Map<String, String>> annotations,

  /// The time at which the regional secret was created.
  required final pulumi.Input<String> createTime,

  /// Customer Managed Encryption for the regional secret.
  /// Structure is documented below.
  required final pulumi.Input<
    List<GetRegionalSecretsSecretCustomerManagedEncryption>
  >
  customerManagedEncryptions,

  /// Whether Terraform will be prevented from destroying the instance. Defaults to "DELETE".
  /// When a 'terraform destroy' or 'terraform apply' would delete the instance,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  required final pulumi.Input<String> deletionPolicy,

  /// Whether Terraform will be prevented from destroying the regional secret. Defaults to false.
  /// When the field is set to true in Terraform state, a 'terraform apply'
  /// or 'terraform destroy' that would delete the federation will fail.
  required final pulumi.Input<bool> deletionProtection,

  /// All of annotations (key/value pairs) present on the resource in GCP, including the annotations configured through Terraform, other clients and services.
  required final pulumi.Input<Map<String, String>> effectiveAnnotations,

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Terraform, other clients and services.
  required final pulumi.Input<Map<String, String>> effectiveLabels,

  /// Timestamp in UTC when the regional secret is scheduled to expire.
  required final pulumi.Input<String> expireTime,

  /// The labels assigned to this regional secret.
  required final pulumi.Input<Map<String, String>> labels,

  /// The location of the regional secret.
  required final pulumi.Input<String> location,

  /// The resource name of the Pub/Sub topic that will be published to.
  required final pulumi.Input<String> name,

  /// An object containing a unique resource identity tied to the regional secret. This identity can be
  /// granted the permissions required by features such as managed rotation.
  required final pulumi.Input<List<GetRegionalSecretsSecretPolicyMember>>
  policyMembers,

  /// The ID of the project.
  required final pulumi.Input<String> project,

  /// The combination of labels configured directly on the resource
  /// and default labels configured on the provider.
  required final pulumi.Input<Map<String, String>> pulumiLabels,

  /// The rotation time and period for a regional secret.
  /// Structure is documented below.
  required final pulumi.Input<List<GetRegionalSecretsSecretRotation>> rotations,

  /// The unique name of the resource.
  required final pulumi.Input<String> secretId,

  /// This defines the type of the secret. Enforces certain structural requirements on the SecretVersions.
  /// For secret of type UNSPECIFIED, the SecretVersions can be of any type.
  /// Supported values are:
  /// * 'CLOUD_SQL_DB_CREDENTIALS': Secrets used for managed rotation of Cloud SQL single-user
  /// credentials. Managed rotation can be enabled on these secrets using the
  /// 'google_secret_manager_regional_secret_managed_rotation' resource. Secret versions cannot
  /// be added manually to secrets of this type.
  /// * 'OTHER_DB_CREDENTIALS': Secrets where the payload contains database credentials.
  /// * 'ACCESS_KEY': Secrets where the payload contains an access key.
  /// * 'CERTIFICATE': Secrets where the payload contains a certificate.
  /// * 'OTHER': Secrets whose type doesn't belong to any of the above types.
  required final pulumi.Input<String> secretType,

  /// A map of resource manager tags.
  /// Resource manager tag keys and values have the same definition as resource manager tags.
  /// Keys must be in the format tagKeys/{tag_key_id}, and values are in the format tagValues/{tag_value_id}.
  required final pulumi.Input<Map<String, String>> tags,

  /// A list of up to 10 Pub/Sub topics to which messages are published when control plane operations are called on the regional secret or its versions.
  /// Structure is documented below.
  required final pulumi.Input<List<GetRegionalSecretsSecretTopic>> topics,

  /// The TTL for the regional secret. A duration in seconds with up to nine fractional digits,
  /// terminated by 's'. Example: "3.5s". Only one of 'ttl' or 'expire_time' can be provided.
  required final pulumi.Input<String> ttl,

  /// Mapping from version alias to version name.
  required final pulumi.Input<Map<String, String>> versionAliases,

  /// The version destroy ttl for the regional secret version.
  required final pulumi.Input<String> versionDestroyTtl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': annotations,
      'createTime': createTime,
      'customerManagedEncryptions':
          pulumi.Input.mapInputValue<
            List<GetRegionalSecretsSecretCustomerManagedEncryption>,
            List<Map<String, dynamic>>
          >(
            customerManagedEncryptions,
            (value) =>
                pulumi.Input.encodeList<
                  GetRegionalSecretsSecretCustomerManagedEncryption,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'deletionPolicy': deletionPolicy,
      'deletionProtection': deletionProtection,
      'effectiveAnnotations': effectiveAnnotations,
      'effectiveLabels': effectiveLabels,
      'expireTime': expireTime,
      'labels': labels,
      'location': location,
      'name': name,
      'policyMembers':
          pulumi.Input.mapInputValue<
            List<GetRegionalSecretsSecretPolicyMember>,
            List<Map<String, dynamic>>
          >(
            policyMembers,
            (value) =>
                pulumi.Input.encodeList<
                  GetRegionalSecretsSecretPolicyMember,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'project': project,
      'pulumiLabels': pulumiLabels,
      'rotations':
          pulumi.Input.mapInputValue<
            List<GetRegionalSecretsSecretRotation>,
            List<Map<String, dynamic>>
          >(
            rotations,
            (value) =>
                pulumi.Input.encodeList<
                  GetRegionalSecretsSecretRotation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'secretId': secretId,
      'secretType': secretType,
      'tags': tags,
      'topics':
          pulumi.Input.mapInputValue<
            List<GetRegionalSecretsSecretTopic>,
            List<Map<String, dynamic>>
          >(
            topics,
            (value) =>
                pulumi.Input.encodeList<
                  GetRegionalSecretsSecretTopic,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ttl': ttl,
      'versionAliases': versionAliases,
      'versionDestroyTtl': versionDestroyTtl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeInput(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      createTime: pulumi.decodeInput(map['createTime'], pulumi.decodeString),
      customerManagedEncryptions: pulumi.decodeInput(
        map['customerManagedEncryptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionalSecretsSecretCustomerManagedEncryption.fromMap,
        ),
      ),
      deletionPolicy: pulumi.decodeInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      deletionProtection: pulumi.decodeInput(
        map['deletionProtection'],
        pulumi.decodeBool,
      ),
      effectiveAnnotations: pulumi.decodeInput(
        map['effectiveAnnotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      effectiveLabels: pulumi.decodeInput(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      expireTime: pulumi.decodeInput(map['expireTime'], pulumi.decodeString),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      policyMembers: pulumi.decodeInput(
        map['policyMembers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionalSecretsSecretPolicyMember.fromMap,
        ),
      ),
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeInput(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      rotations: pulumi.decodeInput(
        map['rotations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionalSecretsSecretRotation.fromMap,
        ),
      ),
      secretId: pulumi.decodeInput(map['secretId'], pulumi.decodeString),
      secretType: pulumi.decodeInput(map['secretType'], pulumi.decodeString),
      tags: pulumi.decodeInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      topics: pulumi.decodeInput(
        map['topics'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionalSecretsSecretTopic.fromMap,
        ),
      ),
      ttl: pulumi.decodeInput(map['ttl'], pulumi.decodeString),
      versionAliases: pulumi.decodeInput(
        map['versionAliases'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      versionDestroyTtl: pulumi.decodeInput(
        map['versionDestroyTtl'],
        pulumi.decodeString,
      ),
    );
  }
}
