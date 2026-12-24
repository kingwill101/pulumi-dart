// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_automanage_get_configuration_profile_hcrpassignment_args_doc}
/// Arguments for getConfigurationProfileHCRPAssignment.
/// {@endtemplate}
/// {@macro pulumi_automanage_get_configuration_profile_hcrpassignment_args_doc}
class const GetConfigurationProfileHCRPAssignmentArgs({
  /// The configuration profile assignment name.
  required final pulumi.Input<String> configurationProfileAssignmentName,

  /// The name of the Arc machine.
  required final pulumi.Input<String> machineName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationProfileAssignmentName': configurationProfileAssignmentName,
      'machineName': machineName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationProfileAssignmentName: pulumi.decodeInput(
        map['configurationProfileAssignmentName'],
        pulumi.decodeString,
      ),
      machineName: pulumi.decodeInput(map['machineName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
