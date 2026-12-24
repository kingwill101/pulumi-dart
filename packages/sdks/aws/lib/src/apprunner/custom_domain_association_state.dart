// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_domain_association_certificate_validation_record.dart';

/// Input properties used for looking up and filtering CustomDomainAssociation resources.
class const CustomDomainAssociationState({
  /// Set of certificate CNAME records used for this domain name. See `certificateValidationRecords` Block below for more details.
  final pulumi.Input<List<CustomDomainAssociationCertificateValidationRecord>?>?
  certificateValidationRecords,

  /// App Runner subdomain of the App Runner service. The custom domain name is mapped to this target name.
  final pulumi.Input<String?>? dnsTarget,

  /// Custom domain endpoint to association. Specify a base domain e.g., `example.com` or a subdomain e.g., `subdomain.example.com`. Must not end with a trailing period. `enableWwwSubdomain` must be set to `false` when using a wildcard domain.
  final pulumi.Input<String?>? domainName,

  /// Whether to associate the subdomain with the App Runner service in addition to the base domain. Defaults to `true`. Must be set to `false` when `domainName` is a wildcard domain.
  final pulumi.Input<bool?>? enableWwwSubdomain,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the App Runner service.
  final pulumi.Input<String?>? serviceArn,

  /// Current state of the certificate `CNAME` record validation. It should change to `SUCCESS` after App Runner completes validation with your DNS.
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateValidationRecords':
          ?pulumi.Input.mapOptionalInputValue<
            List<CustomDomainAssociationCertificateValidationRecord>,
            List<Map<String, dynamic>>
          >(
            certificateValidationRecords,
            (value) =>
                pulumi.Input.encodeList<
                  CustomDomainAssociationCertificateValidationRecord,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dnsTarget': ?dnsTarget,
      'domainName': ?domainName,
      'enableWwwSubdomain': ?enableWwwSubdomain,
      'region': ?region,
      'serviceArn': ?serviceArn,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateValidationRecords: pulumi.decodeOptionalInput(
        map['certificateValidationRecords'],
        (value) => pulumi.decodeObjectList(
          value,
          CustomDomainAssociationCertificateValidationRecord.fromMap,
        ),
      ),
      dnsTarget: pulumi.decodeOptionalInput(
        map['dnsTarget'],
        pulumi.decodeString,
      ),
      domainName: pulumi.decodeOptionalInput(
        map['domainName'],
        pulumi.decodeString,
      ),
      enableWwwSubdomain: pulumi.decodeOptionalInput(
        map['enableWwwSubdomain'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      serviceArn: pulumi.decodeOptionalInput(
        map['serviceArn'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
