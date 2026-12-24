// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'certifiate_certificate_policy_issuer_parameters.dart';
import 'certifiate_certificate_policy_key_properties.dart';
import 'certifiate_certificate_policy_lifetime_action.dart';
import 'certifiate_certificate_policy_secret_properties.dart';
import 'certifiate_certificate_policy_x509_certificate_properties.dart';

class const CertifiateCertificatePolicy({
  /// A `issuerParameters` block as defined below.
  required final pulumi.Input<CertifiateCertificatePolicyIssuerParameters>
  issuerParameters,

  /// A `keyProperties` block as defined below.
  required final pulumi.Input<CertifiateCertificatePolicyKeyProperties>
  keyProperties,

  /// A `lifetimeAction` block as defined below.
  final pulumi.Input<List<CertifiateCertificatePolicyLifetimeAction>?>?
  lifetimeActions,

  /// A `secretProperties` block as defined below.
  required final pulumi.Input<CertifiateCertificatePolicySecretProperties>
  secretProperties,

  /// A `x509CertificateProperties` block as defined below. Required when `certificate` block is not specified.
  final pulumi.Input<CertifiateCertificatePolicyX509CertificateProperties?>?
  x509CertificateProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'issuerParameters':
          pulumi.Input.mapInputValue<
            CertifiateCertificatePolicyIssuerParameters,
            Map<String, dynamic>
          >(issuerParameters, (value) => value.toMap()),
      'keyProperties':
          pulumi.Input.mapInputValue<
            CertifiateCertificatePolicyKeyProperties,
            Map<String, dynamic>
          >(keyProperties, (value) => value.toMap()),
      'lifetimeActions':
          ?pulumi.Input.mapOptionalInputValue<
            List<CertifiateCertificatePolicyLifetimeAction>,
            List<Map<String, dynamic>>
          >(
            lifetimeActions,
            (value) =>
                pulumi.Input.encodeList<
                  CertifiateCertificatePolicyLifetimeAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'secretProperties':
          pulumi.Input.mapInputValue<
            CertifiateCertificatePolicySecretProperties,
            Map<String, dynamic>
          >(secretProperties, (value) => value.toMap()),
      'x509CertificateProperties':
          ?pulumi.Input.mapOptionalInputValue<
            CertifiateCertificatePolicyX509CertificateProperties,
            Map<String, dynamic>
          >(x509CertificateProperties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      issuerParameters: pulumi.decodeObjectInput(
        map['issuerParameters'],
        CertifiateCertificatePolicyIssuerParameters.fromMap,
      ),
      keyProperties: pulumi.decodeObjectInput(
        map['keyProperties'],
        CertifiateCertificatePolicyKeyProperties.fromMap,
      ),
      lifetimeActions: pulumi.decodeOptionalInput(
        map['lifetimeActions'],
        (value) => pulumi.decodeObjectList(
          value,
          CertifiateCertificatePolicyLifetimeAction.fromMap,
        ),
      ),
      secretProperties: pulumi.decodeObjectInput(
        map['secretProperties'],
        CertifiateCertificatePolicySecretProperties.fromMap,
      ),
      x509CertificateProperties: pulumi.decodeOptionalObjectInput(
        map['x509CertificateProperties'],
        CertifiateCertificatePolicyX509CertificateProperties.fromMap,
      ),
    );
  }
}
