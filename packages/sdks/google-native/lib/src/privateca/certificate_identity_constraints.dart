// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'expr.dart';

/// Describes constraints on a Certificate's Subject and SubjectAltNames.
class const CertificateIdentityConstraints({
  /// If this is true, the SubjectAltNames extension may be copied from a certificate request into the signed certificate. Otherwise, the requested SubjectAltNames will be discarded.
  required final pulumi.Input<bool> allowSubjectAltNamesPassthrough,

  /// If this is true, the Subject field may be copied from a certificate request into the signed certificate. Otherwise, the requested Subject will be discarded.
  required final pulumi.Input<bool> allowSubjectPassthrough,

  /// Optional. A CEL expression that may be used to validate the resolved X.509 Subject and/or Subject Alternative Name before a certificate is signed. To see the full allowed syntax and some examples, see https://cloud.google.com/certificate-authority-service/docs/using-cel
  final pulumi.Input<Expr?>? celExpression,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowSubjectAltNamesPassthrough': allowSubjectAltNamesPassthrough,
      'allowSubjectPassthrough': allowSubjectPassthrough,
      'celExpression':
          ?pulumi.Input.mapOptionalInputValue<Expr, Map<String, dynamic>>(
            celExpression,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowSubjectAltNamesPassthrough: pulumi.decodeInput(
        map['allowSubjectAltNamesPassthrough'],
        pulumi.decodeBool,
      ),
      allowSubjectPassthrough: pulumi.decodeInput(
        map['allowSubjectPassthrough'],
        pulumi.decodeBool,
      ),
      celExpression: pulumi.decodeOptionalObjectInput(
        map['celExpression'],
        Expr.fromMap,
      ),
    );
  }
}
