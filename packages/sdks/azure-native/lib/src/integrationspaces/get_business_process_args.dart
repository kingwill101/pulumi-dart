// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_integrationspaces_get_business_process_args_doc}
/// Arguments for getBusinessProcess.
/// {@endtemplate}
/// {@macro pulumi_integrationspaces_get_business_process_args_doc}
class const GetBusinessProcessArgs({
  /// The name of the Application
  required final pulumi.Input<String> applicationName,

  /// The name of the business process
  required final pulumi.Input<String> businessProcessName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the space
  required final pulumi.Input<String> spaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationName': applicationName,
      'businessProcessName': businessProcessName,
      'resourceGroupName': resourceGroupName,
      'spaceName': spaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationName: pulumi.decodeInput(
        map['applicationName'],
        pulumi.decodeString,
      ),
      businessProcessName: pulumi.decodeInput(
        map['businessProcessName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      spaceName: pulumi.decodeInput(map['spaceName'], pulumi.decodeString),
    );
  }
}
