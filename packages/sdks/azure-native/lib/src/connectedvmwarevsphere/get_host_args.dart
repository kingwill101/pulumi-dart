// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_connectedvmwarevsphere_get_host_args_doc}
/// Arguments for getHost.
/// {@endtemplate}
/// {@macro pulumi_connectedvmwarevsphere_get_host_args_doc}
class const GetHostArgs({
  /// Name of the host.
  required final pulumi.Input<String> hostName,

  /// The Resource Group Name.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostName': hostName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostName: pulumi.decodeInput(map['hostName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
