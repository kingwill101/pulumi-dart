// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_desktopvirtualization_session_host_args_doc}
/// The set of arguments for SessionHost.
/// {@endtemplate}
/// {@macro pulumi_desktopvirtualization_session_host_args_doc}
class const SessionHostArgs({
  /// Allow a new session.
  final pulumi.Input<bool?>? allowNewSession,

  /// User assigned to SessionHost.
  final pulumi.Input<String?>? assignedUser,

  /// Friendly name of SessionHost
  final pulumi.Input<String?>? friendlyName,

  /// The name of the host pool within the specified resource group
  required final pulumi.Input<String> hostPoolName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the session host within the specified host pool
  final pulumi.Input<String?>? sessionHostName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowNewSession': ?allowNewSession,
      'assignedUser': ?assignedUser,
      'friendlyName': ?friendlyName,
      'hostPoolName': hostPoolName,
      'resourceGroupName': resourceGroupName,
      'sessionHostName': ?sessionHostName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowNewSession: pulumi.decodeOptionalInput(
        map['allowNewSession'],
        pulumi.decodeBool,
      ),
      assignedUser: pulumi.decodeOptionalInput(
        map['assignedUser'],
        pulumi.decodeString,
      ),
      friendlyName: pulumi.decodeOptionalInput(
        map['friendlyName'],
        pulumi.decodeString,
      ),
      hostPoolName: pulumi.decodeInput(
        map['hostPoolName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sessionHostName: pulumi.decodeOptionalInput(
        map['sessionHostName'],
        pulumi.decodeString,
      ),
    );
  }
}
