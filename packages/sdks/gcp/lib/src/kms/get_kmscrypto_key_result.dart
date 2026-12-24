// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_kmscrypto_key_key_access_justifications_policy.dart';
import 'get_kmscrypto_key_primary.dart';
import 'get_kmscrypto_key_version_template.dart';

/// Result data returned by getKMSCryptoKey.
class const GetKMSCryptoKeyResult({
  final String? cryptoKeyBackend,
  final String? deletionPolicy,
  final String? destroyScheduledDuration,
  final Map<String, String>? effectiveLabels,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final bool? importOnly,
  final List<GetKMSCryptoKeyKeyAccessJustificationsPolicy>?
  keyAccessJustificationsPolicies,
  final String? keyRing,
  final Map<String, String>? labels,
  final String? name,
  final List<GetKMSCryptoKeyPrimary>? primaries,
  final Map<String, String>? pulumiLabels,

  /// Defines the cryptographic capabilities of the key.
  final String? purpose,

  /// Every time this period passes, generate a new CryptoKeyVersion and set it as
  /// the primary. The first rotation will take place after the specified period. The rotation period has the format
  /// of a decimal number with up to 9 fractional digits, followed by the letter s (seconds).
  final String? rotationPeriod,
  final bool? skipInitialVersionCreation,
  final List<GetKMSCryptoKeyVersionTemplate>? versionTemplates,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cryptoKeyBackend': ?cryptoKeyBackend,
      'deletionPolicy': ?deletionPolicy,
      'destroyScheduledDuration': ?destroyScheduledDuration,
      'effectiveLabels': ?effectiveLabels,
      'id': ?id,
      'importOnly': ?importOnly,
      'keyAccessJustificationsPolicies':
          ?switch (keyAccessJustificationsPolicies) {
            null => null,
            final guardedValue =>
              pulumi.Input.encodeList<
                GetKMSCryptoKeyKeyAccessJustificationsPolicy,
                Map<String, dynamic>
              >(guardedValue, (value) => value.toMap()),
          },
      'keyRing': ?keyRing,
      'labels': ?labels,
      'name': ?name,
      'primaries': ?switch (primaries) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetKMSCryptoKeyPrimary, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'pulumiLabels': ?pulumiLabels,
      'purpose': ?purpose,
      'rotationPeriod': ?rotationPeriod,
      'skipInitialVersionCreation': ?skipInitialVersionCreation,
      'versionTemplates': ?switch (versionTemplates) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetKMSCryptoKeyVersionTemplate,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cryptoKeyBackend: pulumi.decodeOptional(
        map['cryptoKeyBackend'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      destroyScheduledDuration: pulumi.decodeOptional(
        map['destroyScheduledDuration'],
        pulumi.decodeString,
      ),
      effectiveLabels: pulumi.decodeOptional(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      importOnly: pulumi.decodeOptional(map['importOnly'], pulumi.decodeBool),
      keyAccessJustificationsPolicies: pulumi.decodeOptional(
        map['keyAccessJustificationsPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetKMSCryptoKeyKeyAccessJustificationsPolicy.fromMap,
        ),
      ),
      keyRing: pulumi.decodeOptional(map['keyRing'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      primaries: pulumi.decodeOptional(
        map['primaries'],
        (value) =>
            pulumi.decodeObjectList(value, GetKMSCryptoKeyPrimary.fromMap),
      ),
      pulumiLabels: pulumi.decodeOptional(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      purpose: pulumi.decodeOptional(map['purpose'], pulumi.decodeString),
      rotationPeriod: pulumi.decodeOptional(
        map['rotationPeriod'],
        pulumi.decodeString,
      ),
      skipInitialVersionCreation: pulumi.decodeOptional(
        map['skipInitialVersionCreation'],
        pulumi.decodeBool,
      ),
      versionTemplates: pulumi.decodeOptional(
        map['versionTemplates'],
        (value) => pulumi.decodeObjectList(
          value,
          GetKMSCryptoKeyVersionTemplate.fromMap,
        ),
      ),
    );
  }
}
