// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_security_get_application_args_doc}
/// Arguments for getApplication.
/// {@endtemplate}
/// {@macro pulumi_security_get_application_args_doc}
class const GetApplicationArgs({
  /// The security Application key - unique key for the standard application
  required final pulumi.Input<String> applicationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'applicationId': applicationId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationId: pulumi.decodeInput(
        map['applicationId'],
        pulumi.decodeString,
      ),
    );
  }
}
