// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CertificateDomainValidationOption({
  /// Domain name for which the certificate should be issued.
  final pulumi.Input<String?>? domainName,

  /// Name of the DNS record to create to validate the certificate.
  final pulumi.Input<String?>? resourceRecordName,

  /// Type of DNS record to create to validate the certificate.
  final pulumi.Input<String?>? resourceRecordType,

  /// Value of the DNS record to create to validate the certificate.
  final pulumi.Input<String?>? resourceRecordValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainName': ?domainName,
      'resourceRecordName': ?resourceRecordName,
      'resourceRecordType': ?resourceRecordType,
      'resourceRecordValue': ?resourceRecordValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainName: pulumi.decodeOptionalInput(
        map['domainName'],
        pulumi.decodeString,
      ),
      resourceRecordName: pulumi.decodeOptionalInput(
        map['resourceRecordName'],
        pulumi.decodeString,
      ),
      resourceRecordType: pulumi.decodeOptionalInput(
        map['resourceRecordType'],
        pulumi.decodeString,
      ),
      resourceRecordValue: pulumi.decodeOptionalInput(
        map['resourceRecordValue'],
        pulumi.decodeString,
      ),
    );
  }
}
