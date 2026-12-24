// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_crypto_keys_key_key_access_justifications_policy.dart';
import 'get_crypto_keys_key_primary.dart';
import 'get_crypto_keys_key_version_template.dart';

class const GetCryptoKeysKey({
  /// The resource name of the backend environment associated with all CryptoKeyVersions within this CryptoKey.
  /// The resource name is in the format "projects/*/locations/*/ekmConnections/*" and only applies to "EXTERNAL_VPC" keys.
  required final pulumi.Input<String> cryptoKeyBackend,

  /// Whether Terraform will be prevented from destroying the instance. Defaults to "DELETE".
  /// When a 'terraform destroy' or 'terraform apply' would delete the instance,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  required final pulumi.Input<String> deletionPolicy,

  /// The period of time that versions of this key spend in the DESTROY_SCHEDULED state before transitioning to DESTROYED.
  /// If not specified at creation time, the default duration is 30 days.
  required final pulumi.Input<String> destroyScheduledDuration,

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Terraform, other clients and services.
  required final pulumi.Input<Map<String, String>> effectiveLabels,
  required final pulumi.Input<String> id,

  /// Whether this key may contain imported versions only.
  required final pulumi.Input<bool> importOnly,

  /// The policy used for Key Access Justifications Policy Enforcement. If this
  /// field is present and this key is enrolled in Key Access Justifications
  /// Policy Enforcement, the policy will be evaluated in encrypt, decrypt, and
  /// sign operations, and the operation will fail if rejected by the policy. The
  /// policy is defined by specifying zero or more allowed justification codes.
  /// https://cloud.google.com/assured-workloads/key-access-justifications/docs/justification-codes
  /// By default, this field is absent, and all justification codes are allowed.
  /// This field is currently in beta and is subject to change.
  required final pulumi.Input<
    List<GetCryptoKeysKeyKeyAccessJustificationsPolicy>
  >
  keyAccessJustificationsPolicies,

  /// The key ring that the keys belongs to. Format: 'projects/{{project}}/locations/{{location}}/keyRings/{{keyRing}}'.,
  final pulumi.Input<String?>? keyRing,

  /// Labels with user-defined metadata to apply to this resource.
  ///
  ///
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field 'effective_labels' for all of the labels present on the resource.
  required final pulumi.Input<Map<String, String>> labels,

  /// The resource name for the CryptoKey.
  final pulumi.Input<String?>? name,

  /// A copy of the primary CryptoKeyVersion that will be used by cryptoKeys.encrypt when this CryptoKey is given in EncryptRequest.name.
  /// Keys with purpose ENCRYPT_DECRYPT may have a primary. For other keys, this field will be unset.
  required final pulumi.Input<List<GetCryptoKeysKeyPrimary>> primaries,

  /// The combination of labels configured directly on the resource
  /// and default labels configured on the provider.
  required final pulumi.Input<Map<String, String>> pulumiLabels,

  /// The immutable purpose of this CryptoKey. See the
  /// [purpose reference](https://cloud.google.com/kms/docs/reference/rest/v1/projects.locations.keyRings.cryptoKeys#CryptoKeyPurpose)
  /// for possible inputs.
  /// Default value is "ENCRYPT_DECRYPT".
  required final pulumi.Input<String> purpose,

  /// Every time this period passes, generate a new CryptoKeyVersion and set it as the primary.
  /// The first rotation will take place after the specified period. The rotation period has
  /// the format of a decimal number with up to 9 fractional digits, followed by the
  /// letter 's' (seconds). It must be greater than a day (ie, 86400).
  required final pulumi.Input<String> rotationPeriod,

  /// If set to true, the request will create a CryptoKey without any CryptoKeyVersions.
  /// You must use the 'google_kms_crypto_key_version' resource to create a new CryptoKeyVersion
  /// or 'google_kms_key_ring_import_job' resource to import the CryptoKeyVersion.
  /// This field is only applicable during initial CryptoKey creation.
  required final pulumi.Input<bool> skipInitialVersionCreation,

  /// A template describing settings for new crypto key versions.
  required final pulumi.Input<List<GetCryptoKeysKeyVersionTemplate>>
  versionTemplates,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cryptoKeyBackend': cryptoKeyBackend,
      'deletionPolicy': deletionPolicy,
      'destroyScheduledDuration': destroyScheduledDuration,
      'effectiveLabels': effectiveLabels,
      'id': id,
      'importOnly': importOnly,
      'keyAccessJustificationsPolicies':
          pulumi.Input.mapInputValue<
            List<GetCryptoKeysKeyKeyAccessJustificationsPolicy>,
            List<Map<String, dynamic>>
          >(
            keyAccessJustificationsPolicies,
            (value) =>
                pulumi.Input.encodeList<
                  GetCryptoKeysKeyKeyAccessJustificationsPolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'keyRing': ?keyRing,
      'labels': labels,
      'name': ?name,
      'primaries':
          pulumi.Input.mapInputValue<
            List<GetCryptoKeysKeyPrimary>,
            List<Map<String, dynamic>>
          >(
            primaries,
            (value) =>
                pulumi.Input.encodeList<
                  GetCryptoKeysKeyPrimary,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'pulumiLabels': pulumiLabels,
      'purpose': purpose,
      'rotationPeriod': rotationPeriod,
      'skipInitialVersionCreation': skipInitialVersionCreation,
      'versionTemplates':
          pulumi.Input.mapInputValue<
            List<GetCryptoKeysKeyVersionTemplate>,
            List<Map<String, dynamic>>
          >(
            versionTemplates,
            (value) =>
                pulumi.Input.encodeList<
                  GetCryptoKeysKeyVersionTemplate,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cryptoKeyBackend: pulumi.decodeInput(
        map['cryptoKeyBackend'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      destroyScheduledDuration: pulumi.decodeInput(
        map['destroyScheduledDuration'],
        pulumi.decodeString,
      ),
      effectiveLabels: pulumi.decodeInput(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      importOnly: pulumi.decodeInput(map['importOnly'], pulumi.decodeBool),
      keyAccessJustificationsPolicies: pulumi.decodeInput(
        map['keyAccessJustificationsPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCryptoKeysKeyKeyAccessJustificationsPolicy.fromMap,
        ),
      ),
      keyRing: pulumi.decodeOptionalInput(map['keyRing'], pulumi.decodeString),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      primaries: pulumi.decodeInput(
        map['primaries'],
        (value) =>
            pulumi.decodeObjectList(value, GetCryptoKeysKeyPrimary.fromMap),
      ),
      pulumiLabels: pulumi.decodeInput(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      purpose: pulumi.decodeInput(map['purpose'], pulumi.decodeString),
      rotationPeriod: pulumi.decodeInput(
        map['rotationPeriod'],
        pulumi.decodeString,
      ),
      skipInitialVersionCreation: pulumi.decodeInput(
        map['skipInitialVersionCreation'],
        pulumi.decodeBool,
      ),
      versionTemplates: pulumi.decodeInput(
        map['versionTemplates'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCryptoKeysKeyVersionTemplate.fromMap,
        ),
      ),
    );
  }
}
