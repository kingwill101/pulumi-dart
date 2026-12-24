// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_authority_access_url.dart';
import 'get_authority_config.dart';
import 'get_authority_key_spec.dart';
import 'get_authority_subordinate_config.dart';
import 'get_authority_user_defined_access_url.dart';

/// Result data returned by getAuthority.
class const GetAuthorityResult({
  final List<GetAuthorityAccessUrl>? accessUrls,
  final String? certificateAuthorityId,
  final List<GetAuthorityConfig>? configs,
  final String? createTime,
  final String? deletionPolicy,
  final bool? deletionProtection,
  final String? desiredState,
  final Map<String, String>? effectiveLabels,
  final String? gcsBucket,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final bool? ignoreActiveCertificatesOnDeletion,
  final List<GetAuthorityKeySpec>? keySpecs,
  final Map<String, String>? labels,
  final String? lifetime,
  final String? location,
  final String? name,
  final String? pemCaCertificate,
  final List<String>? pemCaCertificates,

  /// The PEM-encoded signed certificate signing request (CSR). This is only set on subordinate certificate authorities that are awaiting user activation.
  final String? pemCsr,
  final String? pool,
  final String? project,
  final Map<String, String>? pulumiLabels,
  final bool? skipGracePeriod,
  final String? state,
  final List<GetAuthoritySubordinateConfig>? subordinateConfigs,
  final String? type,
  final String? updateTime,
  final List<GetAuthorityUserDefinedAccessUrl>? userDefinedAccessUrls,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessUrls': ?switch (accessUrls) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetAuthorityAccessUrl, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'certificateAuthorityId': ?certificateAuthorityId,
      'configs': ?switch (configs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetAuthorityConfig, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'deletionProtection': ?deletionProtection,
      'desiredState': ?desiredState,
      'effectiveLabels': ?effectiveLabels,
      'gcsBucket': ?gcsBucket,
      'id': ?id,
      'ignoreActiveCertificatesOnDeletion': ?ignoreActiveCertificatesOnDeletion,
      'keySpecs': ?switch (keySpecs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetAuthorityKeySpec, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'labels': ?labels,
      'lifetime': ?lifetime,
      'location': ?location,
      'name': ?name,
      'pemCaCertificate': ?pemCaCertificate,
      'pemCaCertificates': ?pemCaCertificates,
      'pemCsr': ?pemCsr,
      'pool': ?pool,
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'skipGracePeriod': ?skipGracePeriod,
      'state': ?state,
      'subordinateConfigs': ?switch (subordinateConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAuthoritySubordinateConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'type': ?type,
      'updateTime': ?updateTime,
      'userDefinedAccessUrls': ?switch (userDefinedAccessUrls) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAuthorityUserDefinedAccessUrl,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessUrls: pulumi.decodeOptional(
        map['accessUrls'],
        (value) =>
            pulumi.decodeObjectList(value, GetAuthorityAccessUrl.fromMap),
      ),
      certificateAuthorityId: pulumi.decodeOptional(
        map['certificateAuthorityId'],
        pulumi.decodeString,
      ),
      configs: pulumi.decodeOptional(
        map['configs'],
        (value) => pulumi.decodeObjectList(value, GetAuthorityConfig.fromMap),
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      deletionProtection: pulumi.decodeOptional(
        map['deletionProtection'],
        pulumi.decodeBool,
      ),
      desiredState: pulumi.decodeOptional(
        map['desiredState'],
        pulumi.decodeString,
      ),
      effectiveLabels: pulumi.decodeOptional(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      gcsBucket: pulumi.decodeOptional(map['gcsBucket'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ignoreActiveCertificatesOnDeletion: pulumi.decodeOptional(
        map['ignoreActiveCertificatesOnDeletion'],
        pulumi.decodeBool,
      ),
      keySpecs: pulumi.decodeOptional(
        map['keySpecs'],
        (value) => pulumi.decodeObjectList(value, GetAuthorityKeySpec.fromMap),
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      lifetime: pulumi.decodeOptional(map['lifetime'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      pemCaCertificate: pulumi.decodeOptional(
        map['pemCaCertificate'],
        pulumi.decodeString,
      ),
      pemCaCertificates: pulumi.decodeOptional(
        map['pemCaCertificates'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      pemCsr: pulumi.decodeOptional(map['pemCsr'], pulumi.decodeString),
      pool: pulumi.decodeOptional(map['pool'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptional(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      skipGracePeriod: pulumi.decodeOptional(
        map['skipGracePeriod'],
        pulumi.decodeBool,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      subordinateConfigs: pulumi.decodeOptional(
        map['subordinateConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAuthoritySubordinateConfig.fromMap,
        ),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      userDefinedAccessUrls: pulumi.decodeOptional(
        map['userDefinedAccessUrls'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAuthorityUserDefinedAccessUrl.fromMap,
        ),
      ),
    );
  }
}
