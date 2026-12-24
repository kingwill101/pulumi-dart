// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appplatform_get_build_service_build_result_log_args_doc}
/// Arguments for getBuildServiceBuildResultLog.
/// {@endtemplate}
/// {@macro pulumi_appplatform_get_build_service_build_result_log_args_doc}
class const GetBuildServiceBuildResultLogArgs({
  /// The name of the build resource.
  required final pulumi.Input<String> buildName,

  /// The name of the build result resource.
  required final pulumi.Input<String> buildResultName,

  /// The name of the build service resource.
  required final pulumi.Input<String> buildServiceName,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Service resource.
  required final pulumi.Input<String> serviceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'buildName': buildName,
      'buildResultName': buildResultName,
      'buildServiceName': buildServiceName,
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      buildName: pulumi.decodeInput(map['buildName'], pulumi.decodeString),
      buildResultName: pulumi.decodeInput(
        map['buildResultName'],
        pulumi.decodeString,
      ),
      buildServiceName: pulumi.decodeInput(
        map['buildServiceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
    );
  }
}
