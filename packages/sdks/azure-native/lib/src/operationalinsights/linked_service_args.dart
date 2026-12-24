// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_operationalinsights_linked_service_args_doc}
/// The set of arguments for LinkedService.
/// {@endtemplate}
/// {@macro pulumi_operationalinsights_linked_service_args_doc}
class const LinkedServiceArgs({
  /// Name of the linkedServices resource
  final pulumi.Input<String?>? linkedServiceName,

  /// The provisioning state of the linked service.
  final pulumi.Input<dynamic>? provisioningState,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The resource id of the resource that will be linked to the workspace. This should be used for linking resources which require read access
  final pulumi.Input<String?>? resourceId,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,

  /// The resource id of the resource that will be linked to the workspace. This should be used for linking resources which require write access
  final pulumi.Input<String?>? writeAccessResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'linkedServiceName': ?linkedServiceName,
      'provisioningState': ?provisioningState,
      'resourceGroupName': resourceGroupName,
      'resourceId': ?resourceId,
      'tags': ?tags,
      'workspaceName': workspaceName,
      'writeAccessResourceId': ?writeAccessResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      linkedServiceName: pulumi.decodeOptionalInput(
        map['linkedServiceName'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptionalInput(
        map['provisioningState'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceId: pulumi.decodeOptionalInput(
        map['resourceId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
      writeAccessResourceId: pulumi.decodeOptionalInput(
        map['writeAccessResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
