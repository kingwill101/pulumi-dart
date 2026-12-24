// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'access_urls_response.dart';
import 'certificate_config_response.dart';
import 'certificate_description_response.dart';
import 'key_version_spec_response.dart';
import 'subordinate_config_response.dart';

/// Result data returned by getCertificateAuthority.
class const GetCertificateAuthorityResult({
  /// URLs for accessing content published by this CA, such as the CA certificate and CRLs.
  final AccessUrlsResponse? accessUrls,

  /// A structured description of this CertificateAuthority's CA certificate and its issuers. Ordered as self-to-root.
  final List<CertificateDescriptionResponse>? caCertificateDescriptions,

  /// Immutable. The config used to create a self-signed X.509 certificate or CSR.
  final CertificateConfigResponse? config,

  /// The time at which this CertificateAuthority was created.
  final String? createTime,

  /// The time at which this CertificateAuthority was soft deleted, if it is in the DELETED state.
  final String? deleteTime,

  /// The time at which this CertificateAuthority will be permanently purged, if it is in the DELETED state.
  final String? expireTime,

  /// Immutable. The name of a Cloud Storage bucket where this CertificateAuthority will publish content, such as the CA certificate and CRLs. This must be a bucket name, without any prefixes (such as `gs://`) or suffixes (such as `.googleapis.com`). For example, to use a bucket named `my-bucket`, you would simply specify `my-bucket`. If not specified, a managed bucket will be created.
  final String? gcsBucket,

  /// Immutable. Used when issuing certificates for this CertificateAuthority. If this CertificateAuthority is a self-signed CertificateAuthority, this key is also used to sign the self-signed CA certificate. Otherwise, it is used to sign a CSR.
  final KeyVersionSpecResponse? keySpec,

  /// Optional. Labels with user-defined metadata.
  final Map<String, String>? labels,

  /// Immutable. The desired lifetime of the CA certificate. Used to create the "not_before_time" and "not_after_time" fields inside an X.509 certificate.
  final String? lifetime,

  /// The resource name for this CertificateAuthority in the format `projects/*/locations/*/caPools/*/certificateAuthorities/*`.
  final String? name,

  /// This CertificateAuthority's certificate chain, including the current CertificateAuthority's certificate. Ordered such that the root issuer is the final element (consistent with RFC 5246). For a self-signed CA, this will only list the current CertificateAuthority's certificate.
  final List<String>? pemCaCertificates,

  /// The State for this CertificateAuthority.
  final String? state,

  /// Optional. If this is a subordinate CertificateAuthority, this field will be set with the subordinate configuration, which describes its issuers. This may be updated, but this CertificateAuthority must continue to validate.
  final SubordinateConfigResponse? subordinateConfig,

  /// The CaPool.Tier of the CaPool that includes this CertificateAuthority.
  final String? tier,

  /// Immutable. The Type of this CertificateAuthority.
  final String? type,

  /// The time at which this CertificateAuthority was last updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessUrls': ?accessUrls?.toMap(),
      'caCertificateDescriptions': ?switch (caCertificateDescriptions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            CertificateDescriptionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'config': ?config?.toMap(),
      'createTime': ?createTime,
      'deleteTime': ?deleteTime,
      'expireTime': ?expireTime,
      'gcsBucket': ?gcsBucket,
      'keySpec': ?keySpec?.toMap(),
      'labels': ?labels,
      'lifetime': ?lifetime,
      'name': ?name,
      'pemCaCertificates': ?pemCaCertificates,
      'state': ?state,
      'subordinateConfig': ?subordinateConfig?.toMap(),
      'tier': ?tier,
      'type': ?type,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessUrls: pulumi.decodeNullableObject(
        map['accessUrls'],
        AccessUrlsResponse.fromMap,
      ),
      caCertificateDescriptions: pulumi.decodeOptional(
        map['caCertificateDescriptions'],
        (value) => pulumi.decodeObjectList(
          value,
          CertificateDescriptionResponse.fromMap,
        ),
      ),
      config: pulumi.decodeNullableObject(
        map['config'],
        CertificateConfigResponse.fromMap,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      deleteTime: pulumi.decodeOptional(map['deleteTime'], pulumi.decodeString),
      expireTime: pulumi.decodeOptional(map['expireTime'], pulumi.decodeString),
      gcsBucket: pulumi.decodeOptional(map['gcsBucket'], pulumi.decodeString),
      keySpec: pulumi.decodeNullableObject(
        map['keySpec'],
        KeyVersionSpecResponse.fromMap,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      lifetime: pulumi.decodeOptional(map['lifetime'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      pemCaCertificates: pulumi.decodeOptional(
        map['pemCaCertificates'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      subordinateConfig: pulumi.decodeNullableObject(
        map['subordinateConfig'],
        SubordinateConfigResponse.fromMap,
      ),
      tier: pulumi.decodeOptional(map['tier'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
