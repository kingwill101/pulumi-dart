// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_scvmm_get_vmm_server_args_doc}
/// Arguments for getVmmServer.
/// {@endtemplate}
/// {@macro pulumi_scvmm_get_vmm_server_args_doc}
class const GetVmmServerArgs({
  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the VMMServer.
  required final pulumi.Input<String> vmmServerName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'vmmServerName': vmmServerName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      vmmServerName: pulumi.decodeInput(
        map['vmmServerName'],
        pulumi.decodeString,
      ),
    );
  }
}
