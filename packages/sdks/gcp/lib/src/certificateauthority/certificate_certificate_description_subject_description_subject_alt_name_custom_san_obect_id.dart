// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CertificateCertificateDescriptionSubjectDescriptionSubjectAltNameCustomSanObectId({
  /// (Output)
  /// An ObjectId specifies an object identifier (OID). These provide context and describe types in ASN.1 messages.
  final pulumi.Input<List<int>?>? objectIdPaths,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'objectIdPaths': ?objectIdPaths};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      objectIdPaths: pulumi.decodeOptionalInput(
        map['objectIdPaths'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
    );
  }
}
