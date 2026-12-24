// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_securityinsights_hunt_relation_args_doc}
/// The set of arguments for HuntRelation.
/// {@endtemplate}
/// {@macro pulumi_securityinsights_hunt_relation_args_doc}
class const HuntRelationArgs({
  /// The hunt id (GUID)
  required final pulumi.Input<String> huntId,

  /// The hunt relation id (GUID)
  final pulumi.Input<String?>? huntRelationId,

  /// List of labels relevant to this hunt
  final pulumi.Input<List<String>?>? labels,

  /// The id of the related resource
  required final pulumi.Input<String> relatedResourceId,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'huntId': huntId,
      'huntRelationId': ?huntRelationId,
      'labels': ?labels,
      'relatedResourceId': relatedResourceId,
      'resourceGroupName': resourceGroupName,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      huntId: pulumi.decodeInput(map['huntId'], pulumi.decodeString),
      huntRelationId: pulumi.decodeOptionalInput(
        map['huntRelationId'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      relatedResourceId: pulumi.decodeInput(
        map['relatedResourceId'],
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
