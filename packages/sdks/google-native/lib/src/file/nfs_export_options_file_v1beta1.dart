// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'nfs_export_options_access_mode_file_v1beta1.dart';
import 'nfs_export_options_security_flavors_item.dart';
import 'nfs_export_options_squash_mode_file_v1beta1.dart';

/// NFS export options specifications.
class const NfsExportOptionsFileV1beta1({
  /// Either READ_ONLY, for allowing only read requests on the exported directory, or READ_WRITE, for allowing both read and write requests. The default is READ_WRITE.
  final pulumi.Input<NfsExportOptionsAccessModeFileV1beta1?>? accessMode,

  /// An integer representing the anonymous group id with a default value of 65534. Anon_gid may only be set with squash_mode of ROOT_SQUASH. An error will be returned if this field is specified for other squash_mode settings.
  final pulumi.Input<String?>? anonGid,

  /// An integer representing the anonymous user id with a default value of 65534. Anon_uid may only be set with squash_mode of ROOT_SQUASH. An error will be returned if this field is specified for other squash_mode settings.
  final pulumi.Input<String?>? anonUid,

  /// List of either an IPv4 addresses in the format `{octet1}.{octet2}.{octet3}.{octet4}` or CIDR ranges in the format `{octet1}.{octet2}.{octet3}.{octet4}/{mask size}` which may mount the file share. Overlapping IP ranges are not allowed, both within and across NfsExportOptions. An error will be returned. The limit is 64 IP ranges/addresses for each FileShareConfig among all NfsExportOptions.
  final pulumi.Input<List<String>?>? ipRanges,

  /// The security flavors allowed for mount operations. The default is AUTH_SYS.
  final pulumi.Input<List<NfsExportOptionsSecurityFlavorsItem>?>?
  securityFlavors,

  /// Either NO_ROOT_SQUASH, for allowing root access on the exported directory, or ROOT_SQUASH, for not allowing root access. The default is NO_ROOT_SQUASH.
  final pulumi.Input<NfsExportOptionsSquashModeFileV1beta1?>? squashMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessMode':
          ?pulumi.Input.mapOptionalInputValue<
            NfsExportOptionsAccessModeFileV1beta1,
            String
          >(accessMode, (value) => value.wireValue),
      'anonGid': ?anonGid,
      'anonUid': ?anonUid,
      'ipRanges': ?ipRanges,
      'securityFlavors':
          ?pulumi.Input.mapOptionalInputValue<
            List<NfsExportOptionsSecurityFlavorsItem>,
            List<String>
          >(
            securityFlavors,
            (value) =>
                pulumi.Input.encodeList<
                  NfsExportOptionsSecurityFlavorsItem,
                  String
                >(value, (value) => value.wireValue),
          ),
      'squashMode':
          ?pulumi.Input.mapOptionalInputValue<
            NfsExportOptionsSquashModeFileV1beta1,
            String
          >(squashMode, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessMode: pulumi.decodeEnumOptionalInput(
        map['accessMode'],
        NfsExportOptionsAccessModeFileV1beta1.fromValue,
      ),
      anonGid: pulumi.decodeOptionalInput(map['anonGid'], pulumi.decodeString),
      anonUid: pulumi.decodeOptionalInput(map['anonUid'], pulumi.decodeString),
      ipRanges: pulumi.decodeOptionalInput(
        map['ipRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      securityFlavors: pulumi.decodeOptionalInput(
        map['securityFlavors'],
        (value) => pulumi.decodeEnumList(
          value,
          NfsExportOptionsSecurityFlavorsItem.fromValue,
        ),
      ),
      squashMode: pulumi.decodeEnumOptionalInput(
        map['squashMode'],
        NfsExportOptionsSquashModeFileV1beta1.fromValue,
      ),
    );
  }
}
