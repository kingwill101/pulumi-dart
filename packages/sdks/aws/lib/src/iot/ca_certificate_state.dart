// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ca_certificate_registration_config.dart';
import 'ca_certificate_validity.dart';

/// Input properties used for looking up and filtering CaCertificate resources.
class const CaCertificateState({
  /// Boolean flag to indicate if the certificate should be active for device authentication.
  final pulumi.Input<bool?>? active,

  /// Boolean flag to indicate if the certificate should be active for device registration.
  final pulumi.Input<bool?>? allowAutoRegistration,

  /// The ARN of the created CA certificate.
  final pulumi.Input<String?>? arn,

  /// PEM encoded CA certificate.
  final pulumi.Input<String?>? caCertificatePem,

  /// The certificate mode in which the CA will be registered. Valid values: `DEFAULT` and `SNI_ONLY`. Default: `DEFAULT`.
  final pulumi.Input<String?>? certificateMode,

  /// The customer version of the CA certificate.
  final pulumi.Input<int?>? customerVersion,

  /// The generation ID of the CA certificate.
  final pulumi.Input<String?>? generationId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Information about the registration configuration. See below.
  final pulumi.Input<CaCertificateRegistrationConfig?>? registrationConfig,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// When the CA certificate is valid.
  final pulumi.Input<List<CaCertificateValidity>?>? validities,

  /// PEM encoded verification certificate containing the common name of a registration code. Review
  /// [CreateVerificationCSR](https://docs.aws.amazon.com/iot/latest/developerguide/register-CA-cert.html). Required if `certificateMode` is `DEFAULT`.
  final pulumi.Input<String?>? verificationCertificatePem,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'active': ?active,
      'allowAutoRegistration': ?allowAutoRegistration,
      'arn': ?arn,
      'caCertificatePem': ?caCertificatePem,
      'certificateMode': ?certificateMode,
      'customerVersion': ?customerVersion,
      'generationId': ?generationId,
      'region': ?region,
      'registrationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            CaCertificateRegistrationConfig,
            Map<String, dynamic>
          >(registrationConfig, (value) => value.toMap()),
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'validities':
          ?pulumi.Input.mapOptionalInputValue<
            List<CaCertificateValidity>,
            List<Map<String, dynamic>>
          >(
            validities,
            (value) =>
                pulumi.Input.encodeList<
                  CaCertificateValidity,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'verificationCertificatePem': ?verificationCertificatePem,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      active: pulumi.decodeOptionalInput(map['active'], pulumi.decodeBool),
      allowAutoRegistration: pulumi.decodeOptionalInput(
        map['allowAutoRegistration'],
        pulumi.decodeBool,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      caCertificatePem: pulumi.decodeOptionalInput(
        map['caCertificatePem'],
        pulumi.decodeString,
      ),
      certificateMode: pulumi.decodeOptionalInput(
        map['certificateMode'],
        pulumi.decodeString,
      ),
      customerVersion: pulumi.decodeOptionalInput(
        map['customerVersion'],
        pulumi.decodeInt,
      ),
      generationId: pulumi.decodeOptionalInput(
        map['generationId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      registrationConfig: pulumi.decodeOptionalObjectInput(
        map['registrationConfig'],
        CaCertificateRegistrationConfig.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      validities: pulumi.decodeOptionalInput(
        map['validities'],
        (value) =>
            pulumi.decodeObjectList(value, CaCertificateValidity.fromMap),
      ),
      verificationCertificatePem: pulumi.decodeOptionalInput(
        map['verificationCertificatePem'],
        pulumi.decodeString,
      ),
    );
  }
}
