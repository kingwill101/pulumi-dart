// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extended_location.dart';
import 'ssh_public_key.dart';

/// {@template pulumi_networkcloud_console_args_doc}
/// The set of arguments for Console.
/// {@endtemplate}
/// {@macro pulumi_networkcloud_console_args_doc}
class const ConsoleArgs({
  /// The name of the virtual machine console.
  final pulumi.Input<String?>? consoleName,

  /// The indicator of whether the console access is enabled.
  required final pulumi.Input<dynamic> enabled,

  /// The date and time after which the key will be disallowed access.
  final pulumi.Input<String?>? expiration,

  /// The extended location of the cluster manager associated with the cluster this virtual machine is created on.
  required final pulumi.Input<ExtendedLocation> extendedLocation,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The SSH public key that will be provisioned for user access. The user is expected to have the corresponding SSH private key for logging in.
  required final pulumi.Input<SshPublicKey> sshPublicKey,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The name of the virtual machine.
  required final pulumi.Input<String> virtualMachineName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consoleName': ?consoleName,
      'enabled': enabled,
      'expiration': ?expiration,
      'extendedLocation':
          pulumi.Input.mapInputValue<ExtendedLocation, Map<String, dynamic>>(
            extendedLocation,
            (value) => value.toMap(),
          ),
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'sshPublicKey':
          pulumi.Input.mapInputValue<SshPublicKey, Map<String, dynamic>>(
            sshPublicKey,
            (value) => value.toMap(),
          ),
      'tags': ?tags,
      'virtualMachineName': virtualMachineName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      consoleName: pulumi.decodeOptionalInput(
        map['consoleName'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeInput(map['enabled'], (value) => value),
      expiration: pulumi.decodeOptionalInput(
        map['expiration'],
        pulumi.decodeString,
      ),
      extendedLocation: pulumi.decodeObjectInput(
        map['extendedLocation'],
        ExtendedLocation.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sshPublicKey: pulumi.decodeObjectInput(
        map['sshPublicKey'],
        SshPublicKey.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      virtualMachineName: pulumi.decodeInput(
        map['virtualMachineName'],
        pulumi.decodeString,
      ),
    );
  }
}
