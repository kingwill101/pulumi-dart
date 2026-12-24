// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'add_vcenter_request_properties.dart';

/// {@template pulumi_recoveryservices_replicationv_center_args_doc}
/// The set of arguments for ReplicationvCenter.
/// {@endtemplate}
/// {@macro pulumi_recoveryservices_replicationv_center_args_doc}
class const ReplicationvCenterArgs({
  /// Fabric name.
  required final pulumi.Input<String> fabricName,

  /// The properties of an add vCenter request.
  final pulumi.Input<AddVCenterRequestProperties?>? properties,

  /// The name of the resource group where the recovery services vault is present.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the recovery services vault.
  required final pulumi.Input<String> resourceName,

  /// vcenter name.
  final pulumi.Input<String?>? vcenterName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fabricName': fabricName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            AddVCenterRequestProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'resourceName': resourceName,
      'vcenterName': ?vcenterName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fabricName: pulumi.decodeInput(map['fabricName'], pulumi.decodeString),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        AddVCenterRequestProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
      vcenterName: pulumi.decodeOptionalInput(
        map['vcenterName'],
        pulumi.decodeString,
      ),
    );
  }
}
