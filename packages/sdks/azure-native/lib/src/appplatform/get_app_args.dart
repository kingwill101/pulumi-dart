// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appplatform_get_app_args_doc}
/// Arguments for getApp.
/// {@endtemplate}
/// {@macro pulumi_appplatform_get_app_args_doc}
class const GetAppArgs({
  /// The name of the App resource.
  required final pulumi.Input<String> appName,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Service resource.
  required final pulumi.Input<String> serviceName,

  /// Indicates whether sync status
  final pulumi.Input<String?>? syncStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appName': appName,
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
      'syncStatus': ?syncStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appName: pulumi.decodeInput(map['appName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
      syncStatus: pulumi.decodeOptionalInput(
        map['syncStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
