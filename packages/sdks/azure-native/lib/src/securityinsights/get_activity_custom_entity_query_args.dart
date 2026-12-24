// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_securityinsights_get_activity_custom_entity_query_args_doc}
/// Arguments for getActivityCustomEntityQuery.
/// {@endtemplate}
/// {@macro pulumi_securityinsights_get_activity_custom_entity_query_args_doc}
class const GetActivityCustomEntityQueryArgs({
  /// entity query ID
  required final pulumi.Input<String> entityQueryId,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'entityQueryId': entityQueryId,
      'resourceGroupName': resourceGroupName,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      entityQueryId: pulumi.decodeInput(
        map['entityQueryId'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
