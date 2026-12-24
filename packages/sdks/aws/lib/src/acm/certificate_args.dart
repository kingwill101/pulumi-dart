// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'certificate_options.dart';
import 'certificate_validation_option.dart';

/// {@template pulumi_acm_certificate_certificate_args_doc}
/// The set of arguments for Certificate.
/// {@endtemplate}
/// {@macro pulumi_acm_certificate_certificate_args_doc}
class const CertificateArgs({
  final pulumi.Input<String?>? certificateAuthorityArn,
  final pulumi.Input<String?>? certificateBody,
  final pulumi.Input<String?>? certificateChain,

  /// Domain to be validated
  final pulumi.Input<String?>? domainName,
  final pulumi.Input<String?>? earlyRenewalDuration,
  final pulumi.Input<String?>? keyAlgorithm,
  final pulumi.Input<CertificateOptions?>? options,
  final pulumi.Input<String?>? privateKey,

  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  final pulumi.Input<String?>? privateKeyWo,
  final pulumi.Input<int?>? privateKeyWoVersion,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  /// * Creating an Amazon issued certificate
  final pulumi.Input<String?>? region,
  final pulumi.Input<List<String>?>? subjectAlternativeNames,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<String?>? validationMethod,
  final pulumi.Input<List<CertificateValidationOption>?>? validationOptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateAuthorityArn': ?certificateAuthorityArn,
      'certificateBody': ?certificateBody,
      'certificateChain': ?certificateChain,
      'domainName': ?domainName,
      'earlyRenewalDuration': ?earlyRenewalDuration,
      'keyAlgorithm': ?keyAlgorithm,
      'options':
          ?pulumi.Input.mapOptionalInputValue<
            CertificateOptions,
            Map<String, dynamic>
          >(options, (value) => value.toMap()),
      'privateKey': ?privateKey,
      'privateKeyWo': ?privateKeyWo,
      'privateKeyWoVersion': ?privateKeyWoVersion,
      'region': ?region,
      'subjectAlternativeNames': ?subjectAlternativeNames,
      'tags': ?tags,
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
      earlyRenewalDuration: pulumi.decodeOptionalInput(
        map['earlyRenewalDuration'],
        pulumi.decodeString,
      ),
      keyAlgorithm: pulumi.decodeOptionalInput(
        map['keyAlgorithm'],
        pulumi.decodeString,
      ),
      options: pulumi.decodeOptionalObjectInput(
        map['options'],
        CertificateOptions.fromMap,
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
      subjectAlternativeNames: pulumi.decodeOptionalInput(
        map['subjectAlternativeNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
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
