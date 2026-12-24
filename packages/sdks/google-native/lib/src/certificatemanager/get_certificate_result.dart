// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_certificate_response.dart';
import 'self_managed_certificate_response.dart';

/// Result data returned by getCertificate.
class const GetCertificateResult({
  /// The creation timestamp of a Certificate.
  final String? createTime,

  /// One or more paragraphs of text description of a certificate.
  final String? description,

  /// The expiry timestamp of a Certificate.
  final String? expireTime,

  /// Set of labels associated with a Certificate.
  final Map<String, String>? labels,

  /// If set, contains configuration and state of a managed certificate.
  final ManagedCertificateResponse? managed,

  /// A user-defined name of the certificate. Certificate names must be unique globally and match pattern `projects/*/locations/*/certificates/*`.
  final String? name,

  /// The PEM-encoded certificate chain.
  final String? pemCertificate,

  /// The list of Subject Alternative Names of dnsName type defined in the certificate (see RFC 5280 4.2.1.6). Managed certificates that haven't been provisioned yet have this field populated with a value of the managed.domains field.
  final List<String>? sanDnsnames,

  /// Immutable. The scope of the certificate.
  final String? scope,

  /// If set, defines data of a self-managed certificate.
  final SelfManagedCertificateResponse? selfManaged,

  /// The last update timestamp of a Certificate.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'description': ?description,
      'expireTime': ?expireTime,
      'labels': ?labels,
      'managed': ?managed?.toMap(),
      'name': ?name,
      'pemCertificate': ?pemCertificate,
      'sanDnsnames': ?sanDnsnames,
      'scope': ?scope,
      'selfManaged': ?selfManaged?.toMap(),
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      expireTime: pulumi.decodeOptional(map['expireTime'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      managed: pulumi.decodeNullableObject(
        map['managed'],
        ManagedCertificateResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      pemCertificate: pulumi.decodeOptional(
        map['pemCertificate'],
        pulumi.decodeString,
      ),
      sanDnsnames: pulumi.decodeOptional(
        map['sanDnsnames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      scope: pulumi.decodeOptional(map['scope'], pulumi.decodeString),
      selfManaged: pulumi.decodeNullableObject(
        map['selfManaged'],
        SelfManagedCertificateResponse.fromMap,
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
