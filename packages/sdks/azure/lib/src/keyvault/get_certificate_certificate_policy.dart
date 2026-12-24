// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_certificate_certificate_policy_issuer_parameter.dart';
import 'get_certificate_certificate_policy_key_property.dart';
import 'get_certificate_certificate_policy_lifetime_action.dart';
import 'get_certificate_certificate_policy_secret_property.dart';
import 'get_certificate_certificate_policy_x509_certificate_property.dart';

class const GetCertificateCertificatePolicy({
  /// A `issuerParameters` block as defined below.
  required final pulumi.Input<
    List<GetCertificateCertificatePolicyIssuerParameter>
  >
  issuerParameters,

  /// A `keyProperties` block as defined below.
  required final pulumi.Input<List<GetCertificateCertificatePolicyKeyProperty>>
  keyProperties,

  /// A `lifetimeAction` block as defined below.
  required final pulumi.Input<
    List<GetCertificateCertificatePolicyLifetimeAction>
  >
  lifetimeActions,

  /// A `secretProperties` block as defined below.
  required final pulumi.Input<
    List<GetCertificateCertificatePolicySecretProperty>
  >
  secretProperties,

  /// An `x509CertificateProperties` block as defined below.
  required final pulumi.Input<
    List<GetCertificateCertificatePolicyX509CertificateProperty>
  >
  x509CertificateProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'issuerParameters':
          pulumi.Input.mapInputValue<
            List<GetCertificateCertificatePolicyIssuerParameter>,
            List<Map<String, dynamic>>
          >(
            issuerParameters,
            (value) =>
                pulumi.Input.encodeList<
                  GetCertificateCertificatePolicyIssuerParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'keyProperties':
          pulumi.Input.mapInputValue<
            List<GetCertificateCertificatePolicyKeyProperty>,
            List<Map<String, dynamic>>
          >(
            keyProperties,
            (value) =>
                pulumi.Input.encodeList<
                  GetCertificateCertificatePolicyKeyProperty,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'lifetimeActions':
          pulumi.Input.mapInputValue<
            List<GetCertificateCertificatePolicyLifetimeAction>,
            List<Map<String, dynamic>>
          >(
            lifetimeActions,
            (value) =>
                pulumi.Input.encodeList<
                  GetCertificateCertificatePolicyLifetimeAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'secretProperties':
          pulumi.Input.mapInputValue<
            List<GetCertificateCertificatePolicySecretProperty>,
            List<Map<String, dynamic>>
          >(
            secretProperties,
            (value) =>
                pulumi.Input.encodeList<
                  GetCertificateCertificatePolicySecretProperty,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'x509CertificateProperties':
          pulumi.Input.mapInputValue<
            List<GetCertificateCertificatePolicyX509CertificateProperty>,
            List<Map<String, dynamic>>
          >(
            x509CertificateProperties,
            (value) =>
                pulumi.Input.encodeList<
                  GetCertificateCertificatePolicyX509CertificateProperty,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      issuerParameters: pulumi.decodeInput(
        map['issuerParameters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCertificateCertificatePolicyIssuerParameter.fromMap,
        ),
      ),
      keyProperties: pulumi.decodeInput(
        map['keyProperties'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCertificateCertificatePolicyKeyProperty.fromMap,
        ),
      ),
      lifetimeActions: pulumi.decodeInput(
        map['lifetimeActions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCertificateCertificatePolicyLifetimeAction.fromMap,
        ),
      ),
      secretProperties: pulumi.decodeInput(
        map['secretProperties'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCertificateCertificatePolicySecretProperty.fromMap,
        ),
      ),
      x509CertificateProperties: pulumi.decodeInput(
        map['x509CertificateProperties'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCertificateCertificatePolicyX509CertificateProperty.fromMap,
        ),
      ),
    );
  }
}
