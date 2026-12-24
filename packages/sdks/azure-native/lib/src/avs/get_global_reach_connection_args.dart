// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_avs_get_global_reach_connection_args_doc}
/// Arguments for getGlobalReachConnection.
/// {@endtemplate}
/// {@macro pulumi_avs_get_global_reach_connection_args_doc}
class const GetGlobalReachConnectionArgs({
  /// Name of the global reach connection
  required final pulumi.Input<String> globalReachConnectionName,

  /// Name of the private cloud
  required final pulumi.Input<String> privateCloudName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'globalReachConnectionName': globalReachConnectionName,
      'privateCloudName': privateCloudName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      globalReachConnectionName: pulumi.decodeInput(
        map['globalReachConnectionName'],
        pulumi.decodeString,
      ),
      privateCloudName: pulumi.decodeInput(
        map['privateCloudName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
