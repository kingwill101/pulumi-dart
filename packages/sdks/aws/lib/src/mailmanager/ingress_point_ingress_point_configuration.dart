// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ingress_point_ingress_point_configuration_tls_auth_configuration.dart';

class const IngressPointIngressPointConfiguration({
  /// ARN of the secret in AWS Secrets Manager that holds the SMTP password, used for `AUTH` ingress points.
  final pulumi.Input<String?>? secretArn,

  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// SMTP password used for `AUTH` ingress points. This argument is not stored in state. If set, requires `smtpPasswordWoVersion` to be set.
  final pulumi.Input<String?>? smtpPasswordWo,

  /// Required when `smtpPasswordWo` is set. Changing this value triggers an update to `smtpPasswordWo`.
  final pulumi.Input<int?>? smtpPasswordWoVersion,

  /// Configuration used to authenticate with `MTLS` ingress points. See `tlsAuthConfiguration` Block for details.
  final pulumi.Input<
    IngressPointIngressPointConfigurationTlsAuthConfiguration?
  >?
  tlsAuthConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'secretArn': ?secretArn,
      'smtpPasswordWo': ?smtpPasswordWo,
      'smtpPasswordWoVersion': ?smtpPasswordWoVersion,
      'tlsAuthConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            IngressPointIngressPointConfigurationTlsAuthConfiguration,
            Map<String, dynamic>
          >(tlsAuthConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      secretArn: pulumi.decodeOptionalInput(
        map['secretArn'],
        pulumi.decodeString,
      ),
      smtpPasswordWo: pulumi.decodeOptionalInput(
        map['smtpPasswordWo'],
        pulumi.decodeString,
      ),
      smtpPasswordWoVersion: pulumi.decodeOptionalInput(
        map['smtpPasswordWoVersion'],
        pulumi.decodeInt,
      ),
      tlsAuthConfiguration: pulumi.decodeOptionalObjectInput(
        map['tlsAuthConfiguration'],
        IngressPointIngressPointConfigurationTlsAuthConfiguration.fromMap,
      ),
    );
  }
}
