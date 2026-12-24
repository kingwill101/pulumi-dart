// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// NFS export options specifications.
class const NfsExportOptionsResponseFileV1beta1({
  /// Either READ_ONLY, for allowing only read requests on the exported directory, or READ_WRITE, for allowing both read and write requests. The default is READ_WRITE.
  required final pulumi.Input<String> accessMode,

  /// An integer representing the anonymous group id with a default value of 65534. Anon_gid may only be set with squash_mode of ROOT_SQUASH. An error will be returned if this field is specified for other squash_mode settings.
  required final pulumi.Input<String> anonGid,

  /// An integer representing the anonymous user id with a default value of 65534. Anon_uid may only be set with squash_mode of ROOT_SQUASH. An error will be returned if this field is specified for other squash_mode settings.
  required final pulumi.Input<String> anonUid,

  /// List of either an IPv4 addresses in the format `{octet1}.{octet2}.{octet3}.{octet4}` or CIDR ranges in the format `{octet1}.{octet2}.{octet3}.{octet4}/{mask size}` which may mount the file share. Overlapping IP ranges are not allowed, both within and across NfsExportOptions. An error will be returned. The limit is 64 IP ranges/addresses for each FileShareConfig among all NfsExportOptions.
  required final pulumi.Input<List<String>> ipRanges,

  /// The security flavors allowed for mount operations. The default is AUTH_SYS.
  required final pulumi.Input<List<String>> securityFlavors,

  /// Either NO_ROOT_SQUASH, for allowing root access on the exported directory, or ROOT_SQUASH, for not allowing root access. The default is NO_ROOT_SQUASH.
  required final pulumi.Input<String> squashMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessMode': accessMode,
      'anonGid': anonGid,
      'anonUid': anonUid,
      'ipRanges': ipRanges,
      'securityFlavors': securityFlavors,
      'squashMode': squashMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessMode: pulumi.decodeInput(map['accessMode'], pulumi.decodeString),
      anonGid: pulumi.decodeInput(map['anonGid'], pulumi.decodeString),
      anonUid: pulumi.decodeInput(map['anonUid'], pulumi.decodeString),
      ipRanges: pulumi.decodeInput(
        map['ipRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      securityFlavors: pulumi.decodeInput(
        map['securityFlavors'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      squashMode: pulumi.decodeInput(map['squashMode'], pulumi.decodeString),
    );
  }
}
