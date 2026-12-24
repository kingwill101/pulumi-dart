// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'certificate_certificate_policy_issuer_parameters.dart';
import 'certificate_certificate_policy_key_properties.dart';
import 'certificate_certificate_policy_lifetime_action.dart';
import 'certificate_certificate_policy_secret_properties.dart';
import 'certificate_certificate_policy_x509_certificate_properties.dart';

class const CertificateCertificatePolicy({
  /// A `issuerParameters` block as defined below.
  required final pulumi.Input<CertificateCertificatePolicyIssuerParameters>
  issuerParameters,

  /// A `keyProperties` block as defined below.
  required final pulumi.Input<CertificateCertificatePolicyKeyProperties>
  keyProperties,

  /// A `lifetimeAction` block as defined below.
  final pulumi.Input<List<CertificateCertificatePolicyLifetimeAction>?>?
  lifetimeActions,

  /// A `secretProperties` block as defined below.
  required final pulumi.Input<CertificateCertificatePolicySecretProperties>
  secretProperties,

  /// A `x509CertificateProperties` block as defined below. Required when `certificate` block is not specified.
  final pulumi.Input<CertificateCertificatePolicyX509CertificateProperties?>?
  x509CertificateProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'issuerParameters':
          pulumi.Input.mapInputValue<
            CertificateCertificatePolicyIssuerParameters,
            Map<String, dynamic>
          >(issuerParameters, (value) => value.toMap()),
      'keyProperties':
          pulumi.Input.mapInputValue<
            CertificateCertificatePolicyKeyProperties,
            Map<String, dynamic>
          >(keyProperties, (value) => value.toMap()),
      'lifetimeActions':
          ?pulumi.Input.mapOptionalInputValue<
            List<CertificateCertificatePolicyLifetimeAction>,
            List<Map<String, dynamic>>
          >(
            lifetimeActions,
            (value) =>
                pulumi.Input.encodeList<
                  CertificateCertificatePolicyLifetimeAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'secretProperties':
          pulumi.Input.mapInputValue<
            CertificateCertificatePolicySecretProperties,
            Map<String, dynamic>
          >(secretProperties, (value) => value.toMap()),
      'x509CertificateProperties':
          ?pulumi.Input.mapOptionalInputValue<
            CertificateCertificatePolicyX509CertificateProperties,
            Map<String, dynamic>
          >(x509CertificateProperties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      issuerParameters: pulumi.decodeObjectInput(
        map['issuerParameters'],
        CertificateCertificatePolicyIssuerParameters.fromMap,
      ),
      keyProperties: pulumi.decodeObjectInput(
        map['keyProperties'],
        CertificateCertificatePolicyKeyProperties.fromMap,
      ),
      lifetimeActions: pulumi.decodeOptionalInput(
        map['lifetimeActions'],
        (value) => pulumi.decodeObjectList(
          value,
          CertificateCertificatePolicyLifetimeAction.fromMap,
        ),
      ),
      secretProperties: pulumi.decodeObjectInput(
        map['secretProperties'],
        CertificateCertificatePolicySecretProperties.fromMap,
      ),
      x509CertificateProperties: pulumi.decodeOptionalObjectInput(
        map['x509CertificateProperties'],
        CertificateCertificatePolicyX509CertificateProperties.fromMap,
      ),
    );
  }
}
