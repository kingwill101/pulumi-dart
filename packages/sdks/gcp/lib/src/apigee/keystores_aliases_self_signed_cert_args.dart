// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'keystores_aliases_self_signed_cert_subject.dart';
import 'keystores_aliases_self_signed_cert_subject_alternative_dns_names.dart';

/// {@template pulumi_apigee_keystores_aliases_self_signed_cert_keystores_aliases_self_signed_cert_args_doc}
/// The set of arguments for KeystoresAliasesSelfSignedCert.
/// {@endtemplate}
/// {@macro pulumi_apigee_keystores_aliases_self_signed_cert_keystores_aliases_self_signed_cert_args_doc}
class const KeystoresAliasesSelfSignedCertArgs({
  /// Alias for the key/certificate pair. Values must match the regular expression [\w\s-.]{1,255}.
  /// This must be provided for all formats except selfsignedcert; self-signed certs may specify the alias in either
  /// this parameter or the JSON body.
  required final pulumi.Input<String> alias,

  /// Validity duration of certificate, in days. Accepts positive non-zero value. Defaults to 365.
  final pulumi.Input<int?>? certValidityInDays,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The Apigee environment name
  required final pulumi.Input<String> environment,

  /// Key size. Default and maximum value is 2048 bits.
  final pulumi.Input<String?>? keySize,

  /// The Apigee keystore name associated in an Apigee environment
  required final pulumi.Input<String> keystore,

  /// The Apigee Organization name associated with the Apigee environment
  required final pulumi.Input<String> orgId,

  /// Signature algorithm to generate private key. Valid values are SHA512withRSA, SHA384withRSA, and SHA256withRSA
  required final pulumi.Input<String> sigAlg,

  /// Subject details.
  /// Structure is documented below.
  required final pulumi.Input<KeystoresAliasesSelfSignedCertSubject> subject,

  /// List of alternative host names. Maximum length is 255 characters for each value.
  /// Structure is documented below.
  final pulumi.Input<KeystoresAliasesSelfSignedCertSubjectAlternativeDnsNames?>?
  subjectAlternativeDnsNames,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alias': alias,
      'certValidityInDays': ?certValidityInDays,
      'deletionPolicy': ?deletionPolicy,
      'environment': environment,
      'keySize': ?keySize,
      'keystore': keystore,
      'orgId': orgId,
      'sigAlg': sigAlg,
      'subject':
          pulumi.Input.mapInputValue<
            KeystoresAliasesSelfSignedCertSubject,
            Map<String, dynamic>
          >(subject, (value) => value.toMap()),
      'subjectAlternativeDnsNames':
          ?pulumi.Input.mapOptionalInputValue<
            KeystoresAliasesSelfSignedCertSubjectAlternativeDnsNames,
            Map<String, dynamic>
          >(subjectAlternativeDnsNames, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alias: pulumi.decodeInput(map['alias'], pulumi.decodeString),
      certValidityInDays: pulumi.decodeOptionalInput(
        map['certValidityInDays'],
        pulumi.decodeInt,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      environment: pulumi.decodeInput(map['environment'], pulumi.decodeString),
      keySize: pulumi.decodeOptionalInput(map['keySize'], pulumi.decodeString),
      keystore: pulumi.decodeInput(map['keystore'], pulumi.decodeString),
      orgId: pulumi.decodeInput(map['orgId'], pulumi.decodeString),
      sigAlg: pulumi.decodeInput(map['sigAlg'], pulumi.decodeString),
      subject: pulumi.decodeObjectInput(
        map['subject'],
        KeystoresAliasesSelfSignedCertSubject.fromMap,
      ),
      subjectAlternativeDnsNames: pulumi.decodeOptionalObjectInput(
        map['subjectAlternativeDnsNames'],
        KeystoresAliasesSelfSignedCertSubjectAlternativeDnsNames.fromMap,
      ),
    );
  }
}
