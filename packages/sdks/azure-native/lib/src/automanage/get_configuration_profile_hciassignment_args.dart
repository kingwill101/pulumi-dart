// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_automanage_get_configuration_profile_hciassignment_args_doc}
/// Arguments for getConfigurationProfileHCIAssignment.
/// {@endtemplate}
/// {@macro pulumi_automanage_get_configuration_profile_hciassignment_args_doc}
class const GetConfigurationProfileHCIAssignmentArgs({
  /// The name of the Arc machine.
  required final pulumi.Input<String> clusterName,

  /// The configuration profile assignment name.
  required final pulumi.Input<String> configurationProfileAssignmentName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterName': clusterName,
      'configurationProfileAssignmentName': configurationProfileAssignmentName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      configurationProfileAssignmentName: pulumi.decodeInput(
        map['configurationProfileAssignmentName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
