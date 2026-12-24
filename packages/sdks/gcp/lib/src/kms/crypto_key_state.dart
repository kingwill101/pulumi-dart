// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'crypto_key_key_access_justifications_policy.dart';
import 'crypto_key_primary.dart';
import 'crypto_key_version_template.dart';

/// Input properties used for looking up and filtering CryptoKey resources.
class const CryptoKeyState({
  /// The resource name of the backend environment associated with all CryptoKeyVersions within this CryptoKey.
  /// The resource name is in the format "projects/*/locations/*/ekmConnections/*" and only applies to "EXTERNAL_VPC" keys.
  final pulumi.Input<String?>? cryptoKeyBackend,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The period of time that versions of this key spend in the DESTROY_SCHEDULED state before transitioning to DESTROYED.
  /// If not specified at creation time, the default duration is 30 days.
  final pulumi.Input<String?>? destroyScheduledDuration,

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Pulumi, other clients and services.
  final pulumi.Input<Map<String, String>?>? effectiveLabels,

  /// Whether this key may contain imported versions only.
  final pulumi.Input<bool?>? importOnly,

  /// (Optional, Beta)
  /// The policy used for Key Access Justifications Policy Enforcement. If this
  /// field is present and this key is enrolled in Key Access Justifications
  /// Policy Enforcement, the policy will be evaluated in encrypt, decrypt, and
  /// sign operations, and the operation will fail if rejected by the policy. The
  /// policy is defined by specifying zero or more allowed justification codes.
  /// https://cloud.google.com/assured-workloads/key-access-justifications/docs/justification-codes
  /// By default, this field is absent, and all justification codes are allowed.
  /// This field is currently in beta and is subject to change.
  /// Structure is documented below.
  final pulumi.Input<CryptoKeyKeyAccessJustificationsPolicy?>?
  keyAccessJustificationsPolicy,

  /// The KeyRing that this key belongs to.
  /// Format: `'projects/{{project}}/locations/{{location}}/keyRings/{{keyRing}}'`.
  final pulumi.Input<String?>? keyRing,

  /// Labels with user-defined metadata to apply to this resource.
  ///
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The resource name for the CryptoKey.
  final pulumi.Input<String?>? name,

  /// A copy of the primary CryptoKeyVersion that will be used by cryptoKeys.encrypt when this CryptoKey is given in EncryptRequest.name.
  /// Keys with purpose ENCRYPT_DECRYPT may have a primary. For other keys, this field will be unset.
  /// Structure is documented below.
  final pulumi.Input<List<CryptoKeyPrimary>?>? primaries,

  /// The combination of labels configured directly on the resource
  /// and default labels configured on the provider.
  final pulumi.Input<Map<String, String>?>? pulumiLabels,

  /// The immutable purpose of this CryptoKey. See the
  /// [purpose reference](https://cloud.google.com/kms/docs/reference/rest/v1/projects.locations.keyRings.cryptoKeys#CryptoKeyPurpose)
  /// for possible inputs.
  /// Default value is "ENCRYPT_DECRYPT".
  final pulumi.Input<String?>? purpose,

  /// Every time this period passes, generate a new CryptoKeyVersion and set it as the primary.
  /// The first rotation will take place after the specified period. The rotation period has
  /// the format of a decimal number with up to 9 fractional digits, followed by the
  /// letter `s` (seconds). It must be greater than a day (ie, 86400).
  final pulumi.Input<String?>? rotationPeriod,

  /// If set to true, the request will create a CryptoKey without any CryptoKeyVersions.
  /// You must use the `gcp.kms.CryptoKeyVersion` resource to create a new CryptoKeyVersion
  /// or `gcp.kms.KeyRingImportJob` resource to import the CryptoKeyVersion.
  /// This field is only applicable during initial CryptoKey creation.
  final pulumi.Input<bool?>? skipInitialVersionCreation,

  /// A template describing settings for new crypto key versions.
  /// Structure is documented below.
  final pulumi.Input<CryptoKeyVersionTemplate?>? versionTemplate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cryptoKeyBackend': ?cryptoKeyBackend,
      'deletionPolicy': ?deletionPolicy,
      'destroyScheduledDuration': ?destroyScheduledDuration,
      'effectiveLabels': ?effectiveLabels,
      'importOnly': ?importOnly,
      'keyAccessJustificationsPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            CryptoKeyKeyAccessJustificationsPolicy,
            Map<String, dynamic>
          >(keyAccessJustificationsPolicy, (value) => value.toMap()),
      'keyRing': ?keyRing,
      'labels': ?labels,
      'name': ?name,
      'primaries':
          ?pulumi.Input.mapOptionalInputValue<
            List<CryptoKeyPrimary>,
            List<Map<String, dynamic>>
          >(
            primaries,
            (value) =>
                pulumi.Input.encodeList<CryptoKeyPrimary, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'pulumiLabels': ?pulumiLabels,
      'purpose': ?purpose,
      'rotationPeriod': ?rotationPeriod,
      'skipInitialVersionCreation': ?skipInitialVersionCreation,
      'versionTemplate':
          ?pulumi.Input.mapOptionalInputValue<
            CryptoKeyVersionTemplate,
            Map<String, dynamic>
          >(versionTemplate, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cryptoKeyBackend: pulumi.decodeOptionalInput(
        map['cryptoKeyBackend'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      destroyScheduledDuration: pulumi.decodeOptionalInput(
        map['destroyScheduledDuration'],
        pulumi.decodeString,
      ),
      effectiveLabels: pulumi.decodeOptionalInput(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      importOnly: pulumi.decodeOptionalInput(
        map['importOnly'],
        pulumi.decodeBool,
      ),
      keyAccessJustificationsPolicy: pulumi.decodeOptionalObjectInput(
        map['keyAccessJustificationsPolicy'],
        CryptoKeyKeyAccessJustificationsPolicy.fromMap,
      ),
      keyRing: pulumi.decodeOptionalInput(map['keyRing'], pulumi.decodeString),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      primaries: pulumi.decodeOptionalInput(
        map['primaries'],
        (value) => pulumi.decodeObjectList(value, CryptoKeyPrimary.fromMap),
      ),
      pulumiLabels: pulumi.decodeOptionalInput(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      purpose: pulumi.decodeOptionalInput(map['purpose'], pulumi.decodeString),
      rotationPeriod: pulumi.decodeOptionalInput(
        map['rotationPeriod'],
        pulumi.decodeString,
      ),
      skipInitialVersionCreation: pulumi.decodeOptionalInput(
        map['skipInitialVersionCreation'],
        pulumi.decodeBool,
      ),
      versionTemplate: pulumi.decodeOptionalObjectInput(
        map['versionTemplate'],
        CryptoKeyVersionTemplate.fromMap,
      ),
    );
  }
}
