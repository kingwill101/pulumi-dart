// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_policyinsights_list_remediation_deployments_at_resource_args_doc}
/// Arguments for listRemediationDeploymentsAtResource.
/// {@endtemplate}
/// {@macro pulumi_policyinsights_list_remediation_deployments_at_resource_args_doc}
class const ListRemediationDeploymentsAtResourceArgs({
  /// The name of the remediation.
  required final pulumi.Input<String> remediationName,

  /// Resource ID.
  required final pulumi.Input<String> resourceId,

  /// Maximum number of records to return.
  final pulumi.Input<int?>? top,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'remediationName': remediationName,
      'resourceId': resourceId,
      'top': ?top,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      remediationName: pulumi.decodeInput(
        map['remediationName'],
        pulumi.decodeString,
      ),
      resourceId: pulumi.decodeInput(map['resourceId'], pulumi.decodeString),
      top: pulumi.decodeOptionalInput(map['top'], pulumi.decodeInt),
    );
  }
}
