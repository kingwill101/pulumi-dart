// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'nfs_location_mount_options.dart';
import 'nfs_location_on_prem_config.dart';

/// {@template pulumi_datasync_nfs_location_nfs_location_args_doc}
/// The set of arguments for NfsLocation.
/// {@endtemplate}
/// {@macro pulumi_datasync_nfs_location_nfs_location_args_doc}
class const NfsLocationArgs({
  /// Configuration block containing mount options used by DataSync to access the NFS Server.
  final pulumi.Input<NfsLocationMountOptions?>? mountOptions,

  /// Configuration block containing information for connecting to the NFS File System.
  required final pulumi.Input<NfsLocationOnPremConfig> onPremConfig,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Specifies the IP address or DNS name of the NFS server. The DataSync Agent(s) use this to mount the NFS server.
  required final pulumi.Input<String> serverHostname,

  /// Subdirectory to perform actions as source or destination. Should be exported by the NFS server.
  required final pulumi.Input<String> subdirectory,

  /// Key-value pairs of resource tags to assign to the DataSync Location. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mountOptions':
          ?pulumi.Input.mapOptionalInputValue<
            NfsLocationMountOptions,
            Map<String, dynamic>
          >(mountOptions, (value) => value.toMap()),
      'onPremConfig':
          pulumi.Input.mapInputValue<
            NfsLocationOnPremConfig,
            Map<String, dynamic>
          >(onPremConfig, (value) => value.toMap()),
      'region': ?region,
      'serverHostname': serverHostname,
      'subdirectory': subdirectory,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mountOptions: pulumi.decodeOptionalObjectInput(
        map['mountOptions'],
        NfsLocationMountOptions.fromMap,
      ),
      onPremConfig: pulumi.decodeObjectInput(
        map['onPremConfig'],
        NfsLocationOnPremConfig.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      serverHostname: pulumi.decodeInput(
        map['serverHostname'],
        pulumi.decodeString,
      ),
      subdirectory: pulumi.decodeInput(
        map['subdirectory'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
