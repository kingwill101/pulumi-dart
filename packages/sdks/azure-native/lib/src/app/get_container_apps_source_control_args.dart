// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_app_get_container_apps_source_control_args_doc}
/// Arguments for getContainerAppsSourceControl.
/// {@endtemplate}
/// {@macro pulumi_app_get_container_apps_source_control_args_doc}
class const GetContainerAppsSourceControlArgs({
  /// Name of the Container App.
  required final pulumi.Input<String> containerAppName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the Container App SourceControl.
  required final pulumi.Input<String> sourceControlName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerAppName': containerAppName,
      'resourceGroupName': resourceGroupName,
      'sourceControlName': sourceControlName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerAppName: pulumi.decodeInput(
        map['containerAppName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sourceControlName: pulumi.decodeInput(
        map['sourceControlName'],
        pulumi.decodeString,
      ),
    );
  }
}
