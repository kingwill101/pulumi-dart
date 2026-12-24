// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents an 'access point' for the share.
class const AllowedClientResponse({
  /// Allow dev flag. Which controls whether to allow creation of devices.
  required final pulumi.Input<bool> allowDev,

  /// Allow the setuid flag.
  required final pulumi.Input<bool> allowSuid,

  /// The subnet of IP addresses permitted to access the share.
  required final pulumi.Input<String> allowedClientsCidr,

  /// Mount permissions.
  required final pulumi.Input<String> mountPermissions,

  /// The network the access point sits on.
  required final pulumi.Input<String> network,

  /// The path to access NFS, in format shareIP:/InstanceID InstanceID is the generated ID instead of customer provided name. example like "10.0.0.0:/g123456789-nfs001"
  required final pulumi.Input<String> nfsPath,

  /// Disable root squashing, which is a feature of NFS. Root squash is a special mapping of the remote superuser (root) identity when using identity authentication.
  required final pulumi.Input<bool> noRootSquash,

  /// The IP address of the share on this network. Assigned automatically during provisioning based on the network's services_cidr.
  required final pulumi.Input<String> shareIp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowDev': allowDev,
      'allowSuid': allowSuid,
      'allowedClientsCidr': allowedClientsCidr,
      'mountPermissions': mountPermissions,
      'network': network,
      'nfsPath': nfsPath,
      'noRootSquash': noRootSquash,
      'shareIp': shareIp,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowDev: pulumi.decodeInput(map['allowDev'], pulumi.decodeBool),
      allowSuid: pulumi.decodeInput(map['allowSuid'], pulumi.decodeBool),
      allowedClientsCidr: pulumi.decodeInput(
        map['allowedClientsCidr'],
        pulumi.decodeString,
      ),
      mountPermissions: pulumi.decodeInput(
        map['mountPermissions'],
        pulumi.decodeString,
      ),
      network: pulumi.decodeInput(map['network'], pulumi.decodeString),
      nfsPath: pulumi.decodeInput(map['nfsPath'], pulumi.decodeString),
      noRootSquash: pulumi.decodeInput(map['noRootSquash'], pulumi.decodeBool),
      shareIp: pulumi.decodeInput(map['shareIp'], pulumi.decodeString),
    );
  }
}
