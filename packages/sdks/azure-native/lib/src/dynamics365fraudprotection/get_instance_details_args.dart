// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dynamics365fraudprotection_get_instance_details_args_doc}
/// Arguments for getInstanceDetails.
/// {@endtemplate}
/// {@macro pulumi_dynamics365fraudprotection_get_instance_details_args_doc}
class const GetInstanceDetailsArgs({
  /// The name of the instance. It must be a minimum of 3 characters, and a maximum of 63.
  required final pulumi.Input<String> instanceName,

  /// The name of the Azure Resource group of which a given DFP instance is part. This name must be at least 1 character in length, and no more than 90.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceName': instanceName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
