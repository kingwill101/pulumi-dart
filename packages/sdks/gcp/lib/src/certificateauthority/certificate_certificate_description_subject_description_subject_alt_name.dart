// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'certificate_certificate_description_subject_description_subject_alt_name_custom_san.dart';

class const CertificateCertificateDescriptionSubjectDescriptionSubjectAltName({
  /// (Output)
  /// Contains additional subject alternative name values.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      CertificateCertificateDescriptionSubjectDescriptionSubjectAltNameCustomSan
    >?
  >?
  customSans,

  /// Contains only valid, fully-qualified host names.
  final pulumi.Input<List<String>?>? dnsNames,

  /// Contains only valid RFC 2822 E-mail addresses.
  final pulumi.Input<List<String>?>? emailAddresses,

  /// Contains only valid 32-bit IPv4 addresses or RFC 4291 IPv6 addresses.
  final pulumi.Input<List<String>?>? ipAddresses,

  /// Contains only valid RFC 3986 URIs.
  final pulumi.Input<List<String>?>? uris,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customSans':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              CertificateCertificateDescriptionSubjectDescriptionSubjectAltNameCustomSan
            >,
            List<Map<String, dynamic>>
          >(
            customSans,
            (value) =>
                pulumi.Input.encodeList<
                  CertificateCertificateDescriptionSubjectDescriptionSubjectAltNameCustomSan,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dnsNames': ?dnsNames,
      'emailAddresses': ?emailAddresses,
      'ipAddresses': ?ipAddresses,
      'uris': ?uris,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customSans: pulumi.decodeOptionalInput(
        map['customSans'],
        (value) => pulumi.decodeObjectList(
          value,
          CertificateCertificateDescriptionSubjectDescriptionSubjectAltNameCustomSan
              .fromMap,
        ),
      ),
      dnsNames: pulumi.decodeOptionalInput(
        map['dnsNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      emailAddresses: pulumi.decodeOptionalInput(
        map['emailAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ipAddresses: pulumi.decodeOptionalInput(
        map['ipAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      uris: pulumi.decodeOptionalInput(
        map['uris'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
