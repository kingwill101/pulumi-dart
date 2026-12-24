// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iotoperations_get_akri_service_args_doc}
/// Arguments for getAkriService.
/// {@endtemplate}
/// {@macro pulumi_iotoperations_get_akri_service_args_doc}
class const GetAkriServiceArgs({
  /// Name of AkriService resource.
  required final pulumi.Input<String> akriServiceName,

  /// Name of instance.
  required final pulumi.Input<String> instanceName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'akriServiceName': akriServiceName,
      'instanceName': instanceName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      akriServiceName: pulumi.decodeInput(
        map['akriServiceName'],
        pulumi.decodeString,
      ),
      instanceName: pulumi.decodeInput(
        map['instanceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
