// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering UploadedCertificate resources.
class const UploadedCertificateState({
  /// PEM encoded TLS certificate.
  final pulumi.Input<String?>? certificate,

  /// (string) Point in time when the Certificate was created at Hetzner Cloud (in ISO-8601 format).
  final pulumi.Input<String?>? created,

  /// (list) Domains and subdomains covered by the certificate.
  final pulumi.Input<List<String>?>? domainNames,

  /// (string) Fingerprint of the certificate.
  final pulumi.Input<String?>? fingerprint,

  /// User-defined labels (key-value pairs) the
  /// certificate should be created with.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Name of the Certificate.
  final pulumi.Input<String?>? name,

  /// (string) Point in time when the Certificate stops being valid (in ISO-8601 format).
  final pulumi.Input<String?>? notValidAfter,

  /// (string) Point in time when the Certificate becomes valid (in ISO-8601 format).
  final pulumi.Input<String?>? notValidBefore,

  /// PEM encoded private key belonging to the certificate.
  final pulumi.Input<String?>? privateKey,
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificate': ?certificate,
      'created': ?created,
      'domainNames': ?domainNames,
      'fingerprint': ?fingerprint,
      'labels': ?labels,
      'name': ?name,
      'notValidAfter': ?notValidAfter,
      'notValidBefore': ?notValidBefore,
      'privateKey': ?privateKey,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificate: pulumi.decodeOptionalInput(
        map['certificate'],
        pulumi.decodeString,
      ),
      created: pulumi.decodeOptionalInput(map['created'], pulumi.decodeString),
      domainNames: pulumi.decodeOptionalInput(
        map['domainNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      fingerprint: pulumi.decodeOptionalInput(
        map['fingerprint'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      notValidAfter: pulumi.decodeOptionalInput(
        map['notValidAfter'],
        pulumi.decodeString,
      ),
      notValidBefore: pulumi.decodeOptionalInput(
        map['notValidBefore'],
        pulumi.decodeString,
      ),
      privateKey: pulumi.decodeOptionalInput(
        map['privateKey'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
