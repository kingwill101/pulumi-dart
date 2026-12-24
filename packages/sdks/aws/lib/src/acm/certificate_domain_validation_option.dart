// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CertificateDomainValidationOption({
  /// Domain to be validated
  final pulumi.Input<String?>? domainName,

  /// The name of the DNS record to create to validate the certificate
  final pulumi.Input<String?>? resourceRecordName,

  /// The type of DNS record to create
  final pulumi.Input<String?>? resourceRecordType,

  /// The value the DNS record needs to have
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
