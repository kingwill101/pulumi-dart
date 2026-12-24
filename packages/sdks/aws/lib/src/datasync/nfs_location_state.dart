// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'nfs_location_mount_options.dart';
import 'nfs_location_on_prem_config.dart';

/// Input properties used for looking up and filtering NfsLocation resources.
class const NfsLocationState({
  /// ARN of the DataSync Location.
  final pulumi.Input<String?>? arn,

  /// Configuration block containing mount options used by DataSync to access the NFS Server.
  final pulumi.Input<NfsLocationMountOptions?>? mountOptions,

  /// Configuration block containing information for connecting to the NFS File System.
  final pulumi.Input<NfsLocationOnPremConfig?>? onPremConfig,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Specifies the IP address or DNS name of the NFS server. The DataSync Agent(s) use this to mount the NFS server.
  final pulumi.Input<String?>? serverHostname,

  /// Subdirectory to perform actions as source or destination. Should be exported by the NFS server.
  final pulumi.Input<String?>? subdirectory,

  /// Key-value pairs of resource tags to assign to the DataSync Location. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<String?>? uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'mountOptions':
          ?pulumi.Input.mapOptionalInputValue<
            NfsLocationMountOptions,
            Map<String, dynamic>
          >(mountOptions, (value) => value.toMap()),
      'onPremConfig':
          ?pulumi.Input.mapOptionalInputValue<
            NfsLocationOnPremConfig,
            Map<String, dynamic>
          >(onPremConfig, (value) => value.toMap()),
      'region': ?region,
      'serverHostname': ?serverHostname,
      'subdirectory': ?subdirectory,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'uri': ?uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      mountOptions: pulumi.decodeOptionalObjectInput(
        map['mountOptions'],
        NfsLocationMountOptions.fromMap,
      ),
      onPremConfig: pulumi.decodeOptionalObjectInput(
        map['onPremConfig'],
        NfsLocationOnPremConfig.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      serverHostname: pulumi.decodeOptionalInput(
        map['serverHostname'],
        pulumi.decodeString,
      ),
      subdirectory: pulumi.decodeOptionalInput(
        map['subdirectory'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      uri: pulumi.decodeOptionalInput(map['uri'], pulumi.decodeString),
    );
  }
}
