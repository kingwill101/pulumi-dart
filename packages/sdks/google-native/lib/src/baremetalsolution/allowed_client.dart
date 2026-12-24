// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'allowed_client_mount_permissions.dart';

/// Represents an 'access point' for the share.
class const AllowedClient({
  /// Allow dev flag. Which controls whether to allow creation of devices.
  final pulumi.Input<bool?>? allowDev,

  /// Allow the setuid flag.
  final pulumi.Input<bool?>? allowSuid,

  /// The subnet of IP addresses permitted to access the share.
  final pulumi.Input<String?>? allowedClientsCidr,

  /// Mount permissions.
  final pulumi.Input<AllowedClientMountPermissions?>? mountPermissions,

  /// The network the access point sits on.
  final pulumi.Input<String?>? network,

  /// Disable root squashing, which is a feature of NFS. Root squash is a special mapping of the remote superuser (root) identity when using identity authentication.
  final pulumi.Input<bool?>? noRootSquash,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowDev': ?allowDev,
      'allowSuid': ?allowSuid,
      'allowedClientsCidr': ?allowedClientsCidr,
      'mountPermissions':
          ?pulumi.Input.mapOptionalInputValue<
            AllowedClientMountPermissions,
            String
          >(mountPermissions, (value) => value.wireValue),
      'network': ?network,
      'noRootSquash': ?noRootSquash,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowDev: pulumi.decodeOptionalInput(map['allowDev'], pulumi.decodeBool),
      allowSuid: pulumi.decodeOptionalInput(
        map['allowSuid'],
        pulumi.decodeBool,
      ),
      allowedClientsCidr: pulumi.decodeOptionalInput(
        map['allowedClientsCidr'],
        pulumi.decodeString,
      ),
      mountPermissions: pulumi.decodeEnumOptionalInput(
        map['mountPermissions'],
        AllowedClientMountPermissions.fromValue,
      ),
      network: pulumi.decodeOptionalInput(map['network'], pulumi.decodeString),
      noRootSquash: pulumi.decodeOptionalInput(
        map['noRootSquash'],
        pulumi.decodeBool,
      ),
    );
  }
}
