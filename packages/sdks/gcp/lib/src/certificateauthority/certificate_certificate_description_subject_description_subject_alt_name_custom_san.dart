// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'certificate_certificate_description_subject_description_subject_alt_name_custom_san_obect_id.dart';

class const CertificateCertificateDescriptionSubjectDescriptionSubjectAltNameCustomSan({
  /// (Output)
  /// Indicates whether or not the name constraints are marked critical.
  final pulumi.Input<bool?>? critical,

  /// (Output)
  /// Describes how some of the technical fields in a certificate should be populated.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      CertificateCertificateDescriptionSubjectDescriptionSubjectAltNameCustomSanObectId
    >?
  >?
  obectIds,

  /// The value of this X.509 extension. A base64-encoded string.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'critical': ?critical,
      'obectIds':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              CertificateCertificateDescriptionSubjectDescriptionSubjectAltNameCustomSanObectId
            >,
            List<Map<String, dynamic>>
          >(
            obectIds,
            (value) =>
                pulumi.Input.encodeList<
                  CertificateCertificateDescriptionSubjectDescriptionSubjectAltNameCustomSanObectId,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      critical: pulumi.decodeOptionalInput(map['critical'], pulumi.decodeBool),
      obectIds: pulumi.decodeOptionalInput(
        map['obectIds'],
        (value) => pulumi.decodeObjectList(
          value,
          CertificateCertificateDescriptionSubjectDescriptionSubjectAltNameCustomSanObectId
              .fromMap,
        ),
      ),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
