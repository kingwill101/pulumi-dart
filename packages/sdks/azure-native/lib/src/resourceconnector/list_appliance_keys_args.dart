// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_resourceconnector_list_appliance_keys_args_doc}
/// Arguments for listApplianceKeys.
/// {@endtemplate}
/// {@macro pulumi_resourceconnector_list_appliance_keys_args_doc}
class const ListApplianceKeysArgs({
  /// This sets the type of artifact being returned, when empty no artifact endpoint is returned.
  final pulumi.Input<String?>? artifactType,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Appliances name.
  required final pulumi.Input<String> resourceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'artifactType': ?artifactType,
      'resourceGroupName': resourceGroupName,
      'resourceName': resourceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      artifactType: pulumi.decodeOptionalInput(
        map['artifactType'],
        pulumi.decodeString,
      ),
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
