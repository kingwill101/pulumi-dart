// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_certificate_pack_certificate.dart';
import 'get_certificate_pack_dcv_delegation_record.dart';
import 'get_certificate_pack_filter.dart';
import 'get_certificate_pack_validation_error.dart';
import 'get_certificate_pack_validation_record.dart';

/// Result data returned by getCertificatePack.
class const GetCertificatePackResult({
  /// Certificate Authority selected for the order.  For information on any certificate authority specific details or restrictions [see this page for more details](https://developers.cloudflare.com/ssl/reference/certificate-authorities).
  /// Available values: "google", "lets*encrypt", "ssl*com".
  final String? certificateAuthority,

  /// The unique identifier for a certificate_pack.
  final String? certificatePackId,

  /// Array of certificates in this pack.
  final List<GetCertificatePackCertificate>? certificates,

  /// Whether or not to add Cloudflare Branding for the order.  This will add a subdomain of sni.cloudflaressl.com as the Common Name if set to true.
  final bool? cloudflareBranding,

  /// DCV Delegation records for domain validation.
  final List<GetCertificatePackDcvDelegationRecord>? dcvDelegationRecords,
  final GetCertificatePackFilter? filter,

  /// Comma separated list of valid host names for the certificate packs. Must contain the zone apex, may not contain more than 50 hosts, and may not be empty.
  final List<String>? hosts,

  /// The unique identifier for a certificate_pack.
  final String? id,

  /// Identifier of the primary certificate in a pack.
  final String? primaryCertificate,

  /// Status of certificate pack.
  /// Available values: "initializing", "pending*validation", "deleted", "pending*issuance", "pending*deployment", "pending*deletion", "pending*expiration", "expired", "active", "initializing*timed*out", "validation*timed*out", "issuance*timed*out", "deployment*timed*out", "deletion*timed*out", "pending*cleanup", "staging*deployment", "staging*active", "deactivating", "inactive", "backup*issued", "holding*deployment".
  final String? status,

  /// Type of certificate pack.
  /// Available values: "mh*custom", "managed*hostname", "sni*custom", "universal", "advanced", "total*tls", "keyless", "legacyCustom".
  final String? type,

  /// Domain validation errors that have been received by the certificate authority (CA).
  final List<GetCertificatePackValidationError>? validationErrors,

  /// Validation Method selected for the order.
  /// Available values: "txt", "http", "email".
  final String? validationMethod,

  /// Certificates' validation records.
  final List<GetCertificatePackValidationRecord>? validationRecords,

  /// Validity Days selected for the order.
  /// Available values: 14, 30, 90, 365.
  final int? validityDays,

  /// Identifier.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateAuthority': ?certificateAuthority,
      'certificatePackId': ?certificatePackId,
      'certificates': ?switch (certificates) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetCertificatePackCertificate,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'cloudflareBranding': ?cloudflareBranding,
      'dcvDelegationRecords': ?switch (dcvDelegationRecords) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetCertificatePackDcvDelegationRecord,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'filter': ?filter?.toMap(),
      'hosts': ?hosts,
      'id': ?id,
      'primaryCertificate': ?primaryCertificate,
      'status': ?status,
      'type': ?type,
      'validationErrors': ?switch (validationErrors) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetCertificatePackValidationError,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'validationMethod': ?validationMethod,
      'validationRecords': ?switch (validationRecords) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetCertificatePackValidationRecord,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'validityDays': ?validityDays,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateAuthority: pulumi.decodeOptional(
        map['certificateAuthority'],
        pulumi.decodeString,
      ),
      certificatePackId: pulumi.decodeOptional(
        map['certificatePackId'],
        pulumi.decodeString,
      ),
      certificates: pulumi.decodeOptional(
        map['certificates'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCertificatePackCertificate.fromMap,
        ),
      ),
      cloudflareBranding: pulumi.decodeOptional(
        map['cloudflareBranding'],
        pulumi.decodeBool,
      ),
      dcvDelegationRecords: pulumi.decodeOptional(
        map['dcvDelegationRecords'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCertificatePackDcvDelegationRecord.fromMap,
        ),
      ),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetCertificatePackFilter.fromMap,
      ),
      hosts: pulumi.decodeOptional(
        map['hosts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      primaryCertificate: pulumi.decodeOptional(
        map['primaryCertificate'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      validationErrors: pulumi.decodeOptional(
        map['validationErrors'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCertificatePackValidationError.fromMap,
        ),
      ),
      validationMethod: pulumi.decodeOptional(
        map['validationMethod'],
        pulumi.decodeString,
      ),
      validationRecords: pulumi.decodeOptional(
        map['validationRecords'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCertificatePackValidationRecord.fromMap,
        ),
      ),
      validityDays: pulumi.decodeOptional(
        map['validityDays'],
        pulumi.decodeInt,
      ),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
