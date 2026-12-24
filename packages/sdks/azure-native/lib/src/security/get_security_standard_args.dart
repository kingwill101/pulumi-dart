// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_security_get_security_standard_args_doc}
/// Arguments for getSecurityStandard.
/// {@endtemplate}
/// {@macro pulumi_security_get_security_standard_args_doc}
class const GetSecurityStandardArgs({
  /// The fully qualified Azure Resource manager identifier of the resource.
  required final pulumi.Input<String> scope,

  /// The Security Standard key - unique key for the standard type
  required final pulumi.Input<String> standardId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'scope': scope, 'standardId': standardId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
      standardId: pulumi.decodeInput(map['standardId'], pulumi.decodeString),
    );
  }
}
