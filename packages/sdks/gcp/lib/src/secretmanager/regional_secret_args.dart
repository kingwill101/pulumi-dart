// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'regional_secret_customer_managed_encryption.dart';
import 'regional_secret_rotation.dart';
import 'regional_secret_topic.dart';

/// {@template pulumi_secretmanager_regional_secret_regional_secret_args_doc}
/// The set of arguments for RegionalSecret.
/// {@endtemplate}
/// {@macro pulumi_secretmanager_regional_secret_regional_secret_args_doc}
class const RegionalSecretArgs({
  /// Custom metadata about the regional secret.
  /// Annotations are distinct from various forms of labels. Annotations exist to allow
  /// client tools to store their own state information without requiring a database.
  /// Annotation keys must be between 1 and 63 characters long, have a UTF-8 encoding of
  /// maximum 128 bytes, begin and end with an alphanumeric character ([a-z0-9A-Z]), and
  /// may have dashes (-), underscores (_), dots (.), and alphanumerics in between these
  /// symbols.
  /// The total size of annotation keys and values must be less than 16KiB.
  /// An object containing a list of "key": value pairs. Example:
  /// { "name": "wrench", "mass": "1.3kg", "count": "3" }.
  ///
  /// **Note**: This field is non-authoritative, and will only manage the annotations present in your configuration.
  /// Please refer to the field `effectiveAnnotations` for all of the annotations present on the resource.
  final pulumi.Input<Map<String, String>?>? annotations,

  /// The customer-managed encryption configuration of the regional secret.
  /// Structure is documented below.
  final pulumi.Input<RegionalSecretCustomerManagedEncryption?>?
  customerManagedEncryption,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Whether Terraform will be prevented from destroying the regional secret. Defaults to false.
  /// When the field is set to true in Terraform state, a `pulumi up`
  /// or `terraform destroy` that would delete the federation will fail.
  final pulumi.Input<bool?>? deletionProtection,

  /// Timestamp in UTC when the regional secret is scheduled to expire. This is always provided on
  /// output, regardless of what was sent on input. A timestamp in RFC3339 UTC "Zulu" format, with
  /// nanosecond resolution and up to nine fractional digits. Examples: "2014-10-02T15:01:23Z" and
  /// "2014-10-02T15:01:23.045123456Z". Only one of `expireTime` or `ttl` can be provided.
  final pulumi.Input<String?>? expireTime,

  /// The labels assigned to this regional secret.
  /// Label keys must be between 1 and 63 characters long, have a UTF-8 encoding of maximum 128 bytes,
  /// and must conform to the following PCRE regular expression: [\p{Ll}\p{Lo}][\p{Ll}\p{Lo}\p{N}_-]{0,62}
  /// Label values must be between 0 and 63 characters long, have a UTF-8 encoding of maximum 128 bytes,
  /// and must conform to the following PCRE regular expression: [\p{Ll}\p{Lo}\p{N}_-]{0,63}
  /// No more than 64 labels can be assigned to a given resource.
  /// An object containing a list of "key": value pairs. Example:
  /// { "name": "wrench", "mass": "1.3kg", "count": "3" }.
  ///
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The location of the regional secret. eg us-central1
  required final pulumi.Input<String> location,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The rotation time and period for a regional secret. At `nextRotationTime`, Secret Manager
  /// will send a Pub/Sub notification to the topics configured on the Secret. `topics` must be
  /// set to configure rotation, unless `secretType` is `CLOUD_SQL_DB_CREDENTIALS`.
  /// Structure is documented below.
  final pulumi.Input<RegionalSecretRotation?>? rotation,

  /// This must be unique within the project.
  required final pulumi.Input<String> secretId,

  /// This defines the type of the secret. Enforces certain structural requirements on the SecretVersions.
  /// For secret of type UNSPECIFIED, the SecretVersions can be of any type.
  /// Supported values are:
  /// * `CLOUD_SQL_DB_CREDENTIALS`: Secrets used for managed rotation of Cloud SQL single-user
  /// credentials. Managed rotation can be enabled on these secrets using the
  /// `gcp.secretmanager.RegionalSecretManagedRotation` resource. Secret versions cannot
  /// be added manually to secrets of this type.
  /// * `OTHER_DB_CREDENTIALS`: Secrets where the payload contains database credentials.
  /// * `ACCESS_KEY`: Secrets where the payload contains an access key.
  /// * `CERTIFICATE`: Secrets where the payload contains a certificate.
  /// * `OTHER`: Secrets whose type doesn't belong to any of the above types.
  final pulumi.Input<String?>? secretType,

  /// A map of resource manager tags.
  /// Resource manager tag keys and values have the same definition as resource manager tags.
  /// Keys must be in the format tagKeys/{tag_key_id}, and values are in the format tagValues/{tag_value_id}.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A list of up to 10 Pub/Sub topics to which messages are published when control plane
  /// operations are called on the regional secret or its versions.
  /// Structure is documented below.
  final pulumi.Input<List<RegionalSecretTopic>?>? topics,

  /// The TTL for the regional secret. A duration in seconds with up to nine fractional digits,
  /// terminated by 's'. Example: "3.5s". Only one of `ttl` or `expireTime` can be provided.
  final pulumi.Input<String?>? ttl,

  /// Mapping from version alias to version name.
  /// A version alias is a string with a maximum length of 63 characters and can contain
  /// uppercase and lowercase letters, numerals, and the hyphen (-) and underscore ('_')
  /// characters. An alias string must start with a letter and cannot be the string
  /// 'latest' or 'NEW'. No more than 50 aliases can be assigned to a given secret.
  /// An object containing a list of "key": value pairs. Example:
  /// { "name": "wrench", "mass": "1.3kg", "count": "3" }.
  final pulumi.Input<Map<String, String>?>? versionAliases,

  /// Secret Version TTL after destruction request.
  /// This is a part of the delayed delete feature on Secret Version.
  /// For secret with versionDestroyTtl&gt;0, version destruction doesn't happen immediately
  /// on calling destroy instead the version goes to a disabled state and
  /// the actual destruction happens after this TTL expires. It must be atleast 24h.
  final pulumi.Input<String?>? versionDestroyTtl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'customerManagedEncryption':
          ?pulumi.Input.mapOptionalInputValue<
            RegionalSecretCustomerManagedEncryption,
            Map<String, dynamic>
          >(customerManagedEncryption, (value) => value.toMap()),
      'deletionPolicy': ?deletionPolicy,
      'deletionProtection': ?deletionProtection,
      'expireTime': ?expireTime,
      'labels': ?labels,
      'location': location,
      'project': ?project,
      'rotation':
          ?pulumi.Input.mapOptionalInputValue<
            RegionalSecretRotation,
            Map<String, dynamic>
          >(rotation, (value) => value.toMap()),
      'secretId': secretId,
      'secretType': ?secretType,
      'tags': ?tags,
      'topics':
          ?pulumi.Input.mapOptionalInputValue<
            List<RegionalSecretTopic>,
            List<Map<String, dynamic>>
          >(
            topics,
            (value) =>
                pulumi.Input.encodeList<
                  RegionalSecretTopic,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ttl': ?ttl,
      'versionAliases': ?versionAliases,
      'versionDestroyTtl': ?versionDestroyTtl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      customerManagedEncryption: pulumi.decodeOptionalObjectInput(
        map['customerManagedEncryption'],
        RegionalSecretCustomerManagedEncryption.fromMap,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      deletionProtection: pulumi.decodeOptionalInput(
        map['deletionProtection'],
        pulumi.decodeBool,
      ),
      expireTime: pulumi.decodeOptionalInput(
        map['expireTime'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      rotation: pulumi.decodeOptionalObjectInput(
        map['rotation'],
        RegionalSecretRotation.fromMap,
      ),
      secretId: pulumi.decodeInput(map['secretId'], pulumi.decodeString),
      secretType: pulumi.decodeOptionalInput(
        map['secretType'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      topics: pulumi.decodeOptionalInput(
        map['topics'],
        (value) => pulumi.decodeObjectList(value, RegionalSecretTopic.fromMap),
      ),
      ttl: pulumi.decodeOptionalInput(map['ttl'], pulumi.decodeString),
      versionAliases: pulumi.decodeOptionalInput(
        map['versionAliases'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      versionDestroyTtl: pulumi.decodeOptionalInput(
        map['versionDestroyTtl'],
        pulumi.decodeString,
      ),
    );
  }
}
