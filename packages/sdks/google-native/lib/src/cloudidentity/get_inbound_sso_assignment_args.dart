// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudidentity_v1_get_inbound_sso_assignment_args_doc}
/// Arguments for getInboundSsoAssignment.
/// {@endtemplate}
/// {@macro pulumi_cloudidentity_v1_get_inbound_sso_assignment_args_doc}
class const GetInboundSsoAssignmentArgs({
  required final pulumi.Input<String> inboundSsoAssignmentId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'inboundSsoAssignmentId': inboundSsoAssignmentId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inboundSsoAssignmentId: pulumi.decodeInput(
        map['inboundSsoAssignmentId'],
        pulumi.decodeString,
      ),
    );
  }
}
