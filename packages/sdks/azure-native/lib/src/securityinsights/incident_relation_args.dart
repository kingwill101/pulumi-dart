// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_securityinsights_incident_relation_args_doc}
/// The set of arguments for IncidentRelation.
/// {@endtemplate}
/// {@macro pulumi_securityinsights_incident_relation_args_doc}
class const IncidentRelationArgs({
  /// Incident ID
  required final pulumi.Input<String> incidentId,

  /// The resource ID of the related resource
  required final pulumi.Input<String> relatedResourceId,

  /// Relation Name
  final pulumi.Input<String?>? relationName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'incidentId': incidentId,
      'relatedResourceId': relatedResourceId,
      'relationName': ?relationName,
      'resourceGroupName': resourceGroupName,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      incidentId: pulumi.decodeInput(map['incidentId'], pulumi.decodeString),
      relatedResourceId: pulumi.decodeInput(
        map['relatedResourceId'],
        pulumi.decodeString,
      ),
      relationName: pulumi.decodeOptionalInput(
        map['relationName'],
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
