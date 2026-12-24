// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_integrationspaces_application_resource_args_doc}
/// The set of arguments for ApplicationResource.
/// {@endtemplate}
/// {@macro pulumi_integrationspaces_application_resource_args_doc}
class const ApplicationResourceArgs({
  /// The name of the Application
  required final pulumi.Input<String> applicationName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The Arm id of the application resource.
  required final pulumi.Input<String> resourceId,

  /// The kind of the application resource.
  final pulumi.Input<String?>? resourceKind,

  /// The name of the application resource.
  final pulumi.Input<String?>? resourceName,

  /// The type of the application resource.
  required final pulumi.Input<String> resourceType,

  /// The name of the space
  required final pulumi.Input<String> spaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationName': applicationName,
      'resourceGroupName': resourceGroupName,
      'resourceId': resourceId,
      'resourceKind': ?resourceKind,
      'resourceName': ?resourceName,
      'resourceType': resourceType,
      'spaceName': spaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationName: pulumi.decodeInput(
        map['applicationName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceId: pulumi.decodeInput(map['resourceId'], pulumi.decodeString),
      resourceKind: pulumi.decodeOptionalInput(
        map['resourceKind'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeOptionalInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
      resourceType: pulumi.decodeInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
      spaceName: pulumi.decodeInput(map['spaceName'], pulumi.decodeString),
    );
  }
}
