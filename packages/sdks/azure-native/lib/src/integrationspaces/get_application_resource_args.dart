// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_integrationspaces_get_application_resource_args_doc}
/// Arguments for getApplicationResource.
/// {@endtemplate}
/// {@macro pulumi_integrationspaces_get_application_resource_args_doc}
class const GetApplicationResourceArgs({
  /// The name of the Application
  required final pulumi.Input<String> applicationName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the application resource.
  required final pulumi.Input<String> resourceName,

  /// The name of the space
  required final pulumi.Input<String> spaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationName': applicationName,
      'resourceGroupName': resourceGroupName,
      'resourceName': resourceName,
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
      resourceName: pulumi.decodeInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
      spaceName: pulumi.decodeInput(map['spaceName'], pulumi.decodeString),
    );
  }
}
