// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_policyinsights_get_remediation_at_resource_args_doc}
/// Arguments for getRemediationAtResource.
/// {@endtemplate}
/// {@macro pulumi_policyinsights_get_remediation_at_resource_args_doc}
class const GetRemediationAtResourceArgs({
  /// The name of the remediation.
  required final pulumi.Input<String> remediationName,

  /// Resource ID.
  required final pulumi.Input<String> resourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'remediationName': remediationName,
      'resourceId': resourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      remediationName: pulumi.decodeInput(
        map['remediationName'],
        pulumi.decodeString,
      ),
      resourceId: pulumi.decodeInput(map['resourceId'], pulumi.decodeString),
    );
  }
}
