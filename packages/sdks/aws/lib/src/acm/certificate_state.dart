// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'certificate_domain_validation_option.dart';
import 'certificate_options.dart';
import 'certificate_renewal_summary.dart';
import 'certificate_validation_option.dart';

/// Input properties used for looking up and filtering Certificate resources.
class const CertificateState({
  /// ARN of the certificate
  final pulumi.Input<String?>? arn,
  final pulumi.Input<String?>? certificateAuthorityArn,
  final pulumi.Input<String?>? certificateBody,
  final pulumi.Input<String?>? certificateChain,

  /// Domain to be validated
  final pulumi.Input<String?>? domainName,

  /// Set of domain validation objects which can be used to complete certificate validation.
  /// Can have more than one element, e.g., if SANs are defined.
  /// Only set if `DNS`-validation was used.
  final pulumi.Input<List<CertificateDomainValidationOption>?>?
  domainValidationOptions,
  final pulumi.Input<String?>? earlyRenewalDuration,
  final pulumi.Input<String?>? keyAlgorithm,

  /// Expiration date and time of the certificate.
  final pulumi.Input<String?>? notAfter,

  /// Start of the validity period of the certificate.
  final pulumi.Input<String?>? notBefore,
  final pulumi.Input<CertificateOptions?>? options,

  /// `true` if a Private certificate eligible for managed renewal is within the `earlyRenewalDuration` period.
  final pulumi.Input<bool?>? pendingRenewal,
  final pulumi.Input<String?>? privateKey,

  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  final pulumi.Input<String?>? privateKeyWo,
  final pulumi.Input<int?>? privateKeyWoVersion,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  /// * Creating an Amazon issued certificate
  final pulumi.Input<String?>? region,

  /// Whether the certificate is eligible for managed renewal.
  final pulumi.Input<String?>? renewalEligibility,

  /// Contains information about the status of ACM's [managed renewal](https://docs.aws.amazon.com/acm/latest/userguide/acm-renewal.html) for the certificate.
  final pulumi.Input<List<CertificateRenewalSummary>?>? renewalSummaries,

  /// Status of the certificate.
  final pulumi.Input<String?>? status,
  final pulumi.Input<List<String>?>? subjectAlternativeNames,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Source of the certificate.
  final pulumi.Input<String?>? type,

  /// List of addresses that received a validation email. Only set if `EMAIL` validation was used.
  final pulumi.Input<List<String>?>? validationEmails,
  final pulumi.Input<String?>? validationMethod,
  final pulumi.Input<List<CertificateValidationOption>?>? validationOptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'certificateAuthorityArn': ?certificateAuthorityArn,
      'certificateBody': ?certificateBody,
      'certificateChain': ?certificateChain,
      'domainName': ?domainName,
      'domainValidationOptions':
          ?pulumi.Input.mapOptionalInputValue<
            List<CertificateDomainValidationOption>,
            List<Map<String, dynamic>>
          >(
            domainValidationOptions,
            (value) =>
                pulumi.Input.encodeList<
                  CertificateDomainValidationOption,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'earlyRenewalDuration': ?earlyRenewalDuration,
      'keyAlgorithm': ?keyAlgorithm,
      'notAfter': ?notAfter,
      'notBefore': ?notBefore,
      'options':
          ?pulumi.Input.mapOptionalInputValue<
            CertificateOptions,
            Map<String, dynamic>
          >(options, (value) => value.toMap()),
      'pendingRenewal': ?pendingRenewal,
      'privateKey': ?privateKey,
      'privateKeyWo': ?privateKeyWo,
      'privateKeyWoVersion': ?privateKeyWoVersion,
      'region': ?region,
      'renewalEligibility': ?renewalEligibility,
      'renewalSummaries':
          ?pulumi.Input.mapOptionalInputValue<
            List<CertificateRenewalSummary>,
            List<Map<String, dynamic>>
          >(
            renewalSummaries,
            (value) =>
                pulumi.Input.encodeList<
                  CertificateRenewalSummary,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'status': ?status,
      'subjectAlternativeNames': ?subjectAlternativeNames,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'type': ?type,
      'validationEmails': ?validationEmails,
      'validationMethod': ?validationMethod,
      'validationOptions':
          ?pulumi.Input.mapOptionalInputValue<
            List<CertificateValidationOption>,
            List<Map<String, dynamic>>
          >(
            validationOptions,
            (value) =>
                pulumi.Input.encodeList<
                  CertificateValidationOption,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      certificateAuthorityArn: pulumi.decodeOptionalInput(
        map['certificateAuthorityArn'],
        pulumi.decodeString,
      ),
      certificateBody: pulumi.decodeOptionalInput(
        map['certificateBody'],
        pulumi.decodeString,
      ),
      certificateChain: pulumi.decodeOptionalInput(
        map['certificateChain'],
        pulumi.decodeString,
      ),
      domainName: pulumi.decodeOptionalInput(
        map['domainName'],
        pulumi.decodeString,
      ),
      domainValidationOptions: pulumi.decodeOptionalInput(
        map['domainValidationOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          CertificateDomainValidationOption.fromMap,
        ),
      ),
      earlyRenewalDuration: pulumi.decodeOptionalInput(
        map['earlyRenewalDuration'],
        pulumi.decodeString,
      ),
      keyAlgorithm: pulumi.decodeOptionalInput(
        map['keyAlgorithm'],
        pulumi.decodeString,
      ),
      notAfter: pulumi.decodeOptionalInput(
        map['notAfter'],
        pulumi.decodeString,
      ),
      notBefore: pulumi.decodeOptionalInput(
        map['notBefore'],
        pulumi.decodeString,
      ),
      options: pulumi.decodeOptionalObjectInput(
        map['options'],
        CertificateOptions.fromMap,
      ),
      pendingRenewal: pulumi.decodeOptionalInput(
        map['pendingRenewal'],
        pulumi.decodeBool,
      ),
      privateKey: pulumi.decodeOptionalInput(
        map['privateKey'],
        pulumi.decodeString,
      ),
      privateKeyWo: pulumi.decodeOptionalInput(
        map['privateKeyWo'],
        pulumi.decodeString,
      ),
      privateKeyWoVersion: pulumi.decodeOptionalInput(
        map['privateKeyWoVersion'],
        pulumi.decodeInt,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      renewalEligibility: pulumi.decodeOptionalInput(
        map['renewalEligibility'],
        pulumi.decodeString,
      ),
      renewalSummaries: pulumi.decodeOptionalInput(
        map['renewalSummaries'],
        (value) =>
            pulumi.decodeObjectList(value, CertificateRenewalSummary.fromMap),
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      subjectAlternativeNames: pulumi.decodeOptionalInput(
        map['subjectAlternativeNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      validationEmails: pulumi.decodeOptionalInput(
        map['validationEmails'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      validationMethod: pulumi.decodeOptionalInput(
        map['validationMethod'],
        pulumi.decodeString,
      ),
      validationOptions: pulumi.decodeOptionalInput(
        map['validationOptions'],
        (value) =>
            pulumi.decodeObjectList(value, CertificateValidationOption.fromMap),
      ),
    );
  }
}
