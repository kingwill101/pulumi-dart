// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The X12 agreement security settings.
class const X12SecuritySettingsResponse({
  /// The authorization qualifier.
  required final pulumi.Input<String> authorizationQualifier,

  /// The authorization value.
  final pulumi.Input<String?>? authorizationValue,

  /// The password value.
  final pulumi.Input<String?>? passwordValue,

  /// The security qualifier.
  required final pulumi.Input<String> securityQualifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationQualifier': authorizationQualifier,
      'authorizationValue': ?authorizationValue,
      'passwordValue': ?passwordValue,
      'securityQualifier': securityQualifier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationQualifier: pulumi.decodeInput(
        map['authorizationQualifier'],
        pulumi.decodeString,
      ),
      authorizationValue: pulumi.decodeOptionalInput(
        map['authorizationValue'],
        pulumi.decodeString,
      ),
      passwordValue: pulumi.decodeOptionalInput(
        map['passwordValue'],
        pulumi.decodeString,
      ),
      securityQualifier: pulumi.decodeInput(
        map['securityQualifier'],
        pulumi.decodeString,
      ),
    );
  }
}
