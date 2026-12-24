// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'certificate_certificate_description_x509_description_key_usage_base_key_usage.dart';
import 'certificate_certificate_description_x509_description_key_usage_extended_key_usage.dart';
import 'certificate_certificate_description_x509_description_key_usage_unknown_extended_key_usage.dart';

class const CertificateCertificateDescriptionX509DescriptionKeyUsage({
  /// Describes high-level ways in which a key may be used.
  /// Structure is documented below.
  final pulumi.Input<
    List<CertificateCertificateDescriptionX509DescriptionKeyUsageBaseKeyUsage>?
  >?
  baseKeyUsages,

  /// Describes high-level ways in which a key may be used.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      CertificateCertificateDescriptionX509DescriptionKeyUsageExtendedKeyUsage
    >?
  >?
  extendedKeyUsages,

  /// An ObjectId specifies an object identifier (OID). These provide context and describe types in ASN.1 messages.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      CertificateCertificateDescriptionX509DescriptionKeyUsageUnknownExtendedKeyUsage
    >?
  >?
  unknownExtendedKeyUsages,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'baseKeyUsages':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              CertificateCertificateDescriptionX509DescriptionKeyUsageBaseKeyUsage
            >,
            List<Map<String, dynamic>>
          >(
            baseKeyUsages,
            (value) =>
                pulumi.Input.encodeList<
                  CertificateCertificateDescriptionX509DescriptionKeyUsageBaseKeyUsage,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'extendedKeyUsages':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              CertificateCertificateDescriptionX509DescriptionKeyUsageExtendedKeyUsage
            >,
            List<Map<String, dynamic>>
          >(
            extendedKeyUsages,
            (value) =>
                pulumi.Input.encodeList<
                  CertificateCertificateDescriptionX509DescriptionKeyUsageExtendedKeyUsage,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'unknownExtendedKeyUsages':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              CertificateCertificateDescriptionX509DescriptionKeyUsageUnknownExtendedKeyUsage
            >,
            List<Map<String, dynamic>>
          >(
            unknownExtendedKeyUsages,
            (value) =>
                pulumi.Input.encodeList<
                  CertificateCertificateDescriptionX509DescriptionKeyUsageUnknownExtendedKeyUsage,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      baseKeyUsages: pulumi.decodeOptionalInput(
        map['baseKeyUsages'],
        (value) => pulumi.decodeObjectList(
          value,
          CertificateCertificateDescriptionX509DescriptionKeyUsageBaseKeyUsage
              .fromMap,
        ),
      ),
      extendedKeyUsages: pulumi.decodeOptionalInput(
        map['extendedKeyUsages'],
        (value) => pulumi.decodeObjectList(
          value,
          CertificateCertificateDescriptionX509DescriptionKeyUsageExtendedKeyUsage
              .fromMap,
        ),
      ),
      unknownExtendedKeyUsages: pulumi.decodeOptionalInput(
        map['unknownExtendedKeyUsages'],
        (value) => pulumi.decodeObjectList(
          value,
          CertificateCertificateDescriptionX509DescriptionKeyUsageUnknownExtendedKeyUsage
              .fromMap,
        ),
      ),
    );
  }
}
