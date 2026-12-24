// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ca_certificate_registration_config.dart';

/// {@template pulumi_iot_ca_certificate_ca_certificate_args_doc}
/// The set of arguments for CaCertificate.
/// {@endtemplate}
/// {@macro pulumi_iot_ca_certificate_ca_certificate_args_doc}
class const CaCertificateArgs({
  /// Boolean flag to indicate if the certificate should be active for device authentication.
  required final pulumi.Input<bool> active,

  /// Boolean flag to indicate if the certificate should be active for device registration.
  required final pulumi.Input<bool> allowAutoRegistration,

  /// PEM encoded CA certificate.
  required final pulumi.Input<String> caCertificatePem,

  /// The certificate mode in which the CA will be registered. Valid values: `DEFAULT` and `SNI_ONLY`. Default: `DEFAULT`.
  final pulumi.Input<String?>? certificateMode,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Information about the registration configuration. See below.
  final pulumi.Input<CaCertificateRegistrationConfig?>? registrationConfig,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// PEM encoded verification certificate containing the common name of a registration code. Review
  /// [CreateVerificationCSR](https://docs.aws.amazon.com/iot/latest/developerguide/register-CA-cert.html). Required if `certificateMode` is `DEFAULT`.
  final pulumi.Input<String?>? verificationCertificatePem,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'active': active,
      'allowAutoRegistration': allowAutoRegistration,
      'caCertificatePem': caCertificatePem,
      'certificateMode': ?certificateMode,
      'region': ?region,
      'registrationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            CaCertificateRegistrationConfig,
            Map<String, dynamic>
          >(registrationConfig, (value) => value.toMap()),
      'tags': ?tags,
      'verificationCertificatePem': ?verificationCertificatePem,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      active: pulumi.decodeInput(map['active'], pulumi.decodeBool),
      allowAutoRegistration: pulumi.decodeInput(
        map['allowAutoRegistration'],
        pulumi.decodeBool,
      ),
      caCertificatePem: pulumi.decodeInput(
        map['caCertificatePem'],
        pulumi.decodeString,
      ),
      certificateMode: pulumi.decodeOptionalInput(
        map['certificateMode'],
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
      verificationCertificatePem: pulumi.decodeOptionalInput(
        map['verificationCertificatePem'],
        pulumi.decodeString,
      ),
    );
  }
}
