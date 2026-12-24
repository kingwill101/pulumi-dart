// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'lb_certificate_domain_validation_record.dart';

/// Input properties used for looking up and filtering LbCertificate resources.
class const LbCertificateState({
  /// ARN of the lightsail certificate.
  final pulumi.Input<String?>? arn,

  /// Timestamp when the instance was created.
  final pulumi.Input<String?>? createdAt,

  /// Domain name (e.g., example.com) for your SSL/TLS certificate.
  final pulumi.Input<String?>? domainName,

  /// Set of domain validation objects which can be used to complete certificate validation. Can have more than one element, e.g., if SANs are defined. Each element contains the following attributes:
  final pulumi.Input<List<LbCertificateDomainValidationRecord>?>?
  domainValidationRecords,

  /// Load balancer name where you want to create the SSL/TLS certificate.
  final pulumi.Input<String?>? lbName,

  /// SSL/TLS certificate name.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Set of domains that should be SANs in the issued certificate. `domainName` attribute is automatically added as a Subject Alternative Name.
  final pulumi.Input<List<String>?>? subjectAlternativeNames,

  /// Support code for the certificate.
  final pulumi.Input<String?>? supportCode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'createdAt': ?createdAt,
      'domainName': ?domainName,
      'domainValidationRecords':
          ?pulumi.Input.mapOptionalInputValue<
            List<LbCertificateDomainValidationRecord>,
            List<Map<String, dynamic>>
          >(
            domainValidationRecords,
            (value) =>
                pulumi.Input.encodeList<
                  LbCertificateDomainValidationRecord,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'lbName': ?lbName,
      'name': ?name,
      'region': ?region,
      'subjectAlternativeNames': ?subjectAlternativeNames,
      'supportCode': ?supportCode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      domainName: pulumi.decodeOptionalInput(
        map['domainName'],
        pulumi.decodeString,
      ),
      domainValidationRecords: pulumi.decodeOptionalInput(
        map['domainValidationRecords'],
        (value) => pulumi.decodeObjectList(
          value,
          LbCertificateDomainValidationRecord.fromMap,
        ),
      ),
      lbName: pulumi.decodeOptionalInput(map['lbName'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      subjectAlternativeNames: pulumi.decodeOptionalInput(
        map['subjectAlternativeNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      supportCode: pulumi.decodeOptionalInput(
        map['supportCode'],
        pulumi.decodeString,
      ),
    );
  }
}
