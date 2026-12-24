// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_security_get_security_contact_args_doc}
/// Arguments for getSecurityContact.
/// {@endtemplate}
/// {@macro pulumi_security_get_security_contact_args_doc}
class const GetSecurityContactArgs({
  /// Name of the security contact object
  required final pulumi.Input<String> securityContactName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'securityContactName': securityContactName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      securityContactName: pulumi.decodeInput(
        map['securityContactName'],
        pulumi.decodeString,
      ),
    );
  }
}
