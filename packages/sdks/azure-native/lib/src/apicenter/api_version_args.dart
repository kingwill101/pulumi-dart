// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apicenter_api_version_args_doc}
/// The set of arguments for ApiVersion.
/// {@endtemplate}
/// {@macro pulumi_apicenter_api_version_args_doc}
class const ApiVersionArgs({
  /// The name of the API.
  required final pulumi.Input<String> apiName,

  /// Current lifecycle stage of the API.
  required final pulumi.Input<dynamic> lifecycleStage,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of Azure API Center service.
  required final pulumi.Input<String> serviceName,

  /// API version title.
  required final pulumi.Input<String> title,

  /// The name of the API version.
  final pulumi.Input<String?>? versionName,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiName': apiName,
      'lifecycleStage': lifecycleStage,
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
      'title': title,
      'versionName': ?versionName,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiName: pulumi.decodeInput(map['apiName'], pulumi.decodeString),
      lifecycleStage: pulumi.decodeInput(
        map['lifecycleStage'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
      title: pulumi.decodeInput(map['title'], pulumi.decodeString),
      versionName: pulumi.decodeOptionalInput(
        map['versionName'],
        pulumi.decodeString,
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
