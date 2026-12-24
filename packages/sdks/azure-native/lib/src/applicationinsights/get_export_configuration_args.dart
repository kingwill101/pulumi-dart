// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_applicationinsights_get_export_configuration_args_doc}
/// Arguments for getExportConfiguration.
/// {@endtemplate}
/// {@macro pulumi_applicationinsights_get_export_configuration_args_doc}
class const GetExportConfigurationArgs({
  /// The Continuous Export configuration ID. This is unique within a Application Insights component.
  required final pulumi.Input<String> exportId,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Application Insights component resource.
  required final pulumi.Input<String> resourceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exportId': exportId,
      'resourceGroupName': resourceGroupName,
      'resourceName': resourceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exportId: pulumi.decodeInput(map['exportId'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
    );
  }
}
