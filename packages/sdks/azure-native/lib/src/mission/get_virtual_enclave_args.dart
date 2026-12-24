// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_mission_get_virtual_enclave_args_doc}
/// Arguments for getVirtualEnclave.
/// {@endtemplate}
/// {@macro pulumi_mission_get_virtual_enclave_args_doc}
class const GetVirtualEnclaveArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the enclaveResource Resource
  required final pulumi.Input<String> virtualEnclaveName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'virtualEnclaveName': virtualEnclaveName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      virtualEnclaveName: pulumi.decodeInput(
        map['virtualEnclaveName'],
        pulumi.decodeString,
      ),
    );
  }
}
