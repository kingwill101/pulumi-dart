// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_devcenter_get_environment_type_args_doc}
/// Arguments for getEnvironmentType.
/// {@endtemplate}
/// {@macro pulumi_devcenter_get_environment_type_args_doc}
class const GetEnvironmentTypeArgs({
  /// The name of the devcenter.
  required final pulumi.Input<String> devCenterName,

  /// The name of the environment type.
  required final pulumi.Input<String> environmentTypeName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'devCenterName': devCenterName,
      'environmentTypeName': environmentTypeName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      devCenterName: pulumi.decodeInput(
        map['devCenterName'],
        pulumi.decodeString,
      ),
      environmentTypeName: pulumi.decodeInput(
        map['environmentTypeName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
