// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'account_encryption.dart';
import 'active_directory.dart';
import 'managed_service_identity.dart';

/// {@template pulumi_netapp_account_args_doc}
/// The set of arguments for Account.
/// {@endtemplate}
/// {@macro pulumi_netapp_account_args_doc}
class const AccountArgs({
  /// The name of the NetApp account
  final pulumi.Input<String?>? accountName,

  /// Active Directories
  final pulumi.Input<List<ActiveDirectory>?>? activeDirectories,

  /// Encryption settings
  final pulumi.Input<AccountEncryption?>? encryption,

  /// The identity used for the resource.
  final pulumi.Input<ManagedServiceIdentity?>? identity,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': ?accountName,
      'activeDirectories':
          ?pulumi.Input.mapOptionalInputValue<
            List<ActiveDirectory>,
            List<Map<String, dynamic>>
          >(
            activeDirectories,
            (value) =>
                pulumi.Input.encodeList<ActiveDirectory, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'encryption':
          ?pulumi.Input.mapOptionalInputValue<
            AccountEncryption,
            Map<String, dynamic>
          >(encryption, (value) => value.toMap()),
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedServiceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeOptionalInput(
        map['accountName'],
        pulumi.decodeString,
      ),
      activeDirectories: pulumi.decodeOptionalInput(
        map['activeDirectories'],
        (value) => pulumi.decodeObjectList(value, ActiveDirectory.fromMap),
      ),
      encryption: pulumi.decodeOptionalObjectInput(
        map['encryption'],
        AccountEncryption.fromMap,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ManagedServiceIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
