// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_loganalytics_linked_service_linked_service_args_doc}
/// The set of arguments for LinkedService.
/// {@endtemplate}
/// {@macro pulumi_loganalytics_linked_service_linked_service_args_doc}
class const LinkedServiceArgs({
  /// The ID of the readable Resource that will be linked to the workspace. This should be used for linking to an Automation Account resource.
  final pulumi.Input<String?>? readAccessId,

  /// The name of the resource group in which the Log Analytics Linked Service is created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// The ID of the Log Analytics Workspace that will contain the Log Analytics Linked Service resource.
  required final pulumi.Input<String> workspaceId,

  /// The ID of the writable Resource that will be linked to the workspace. This should be used for linking to a Log Analytics Cluster resource.
  ///
  /// &gt; **Note:** You must define at least one of the above access resource id attributes (e.g. `readAccessId` or `writeAccessId`).
  final pulumi.Input<String?>? writeAccessId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'readAccessId': ?readAccessId,
      'resourceGroupName': resourceGroupName,
      'workspaceId': workspaceId,
      'writeAccessId': ?writeAccessId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      readAccessId: pulumi.decodeOptionalInput(
        map['readAccessId'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      workspaceId: pulumi.decodeInput(map['workspaceId'], pulumi.decodeString),
      writeAccessId: pulumi.decodeOptionalInput(
        map['writeAccessId'],
        pulumi.decodeString,
      ),
    );
  }
}
