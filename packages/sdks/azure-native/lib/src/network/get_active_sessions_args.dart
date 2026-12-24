// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_active_sessions_args_doc}
/// Arguments for getActiveSessions.
/// {@endtemplate}
/// {@macro pulumi_network_get_active_sessions_args_doc}
class const GetActiveSessionsArgs({
  /// The name of the Bastion Host.
  required final pulumi.Input<String> bastionHostName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bastionHostName': bastionHostName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bastionHostName: pulumi.decodeInput(
        map['bastionHostName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
