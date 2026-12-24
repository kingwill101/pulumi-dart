// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'location_smb_mount_options.dart';

/// {@template pulumi_datasync_location_smb_location_smb_args_doc}
/// The set of arguments for LocationSmb.
/// {@endtemplate}
/// {@macro pulumi_datasync_location_smb_location_smb_args_doc}
class const LocationSmbArgs({
  /// A list of DataSync Agent ARNs with which this location will be associated.
  required final pulumi.Input<List<String>> agentArns,

  /// The name of the Windows domain the SMB server belongs to.
  final pulumi.Input<String?>? domain,

  /// Configuration block containing mount options used by DataSync to access the SMB Server. Can be `AUTOMATIC`, `SMB2`, or `SMB3`.
  final pulumi.Input<LocationSmbMountOptions?>? mountOptions,

  /// The password of the user who can mount the share and has file permissions in the SMB.
  required final pulumi.Input<String> password,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Specifies the IP address or DNS name of the SMB server. The DataSync Agent(s) use this to mount the SMB share.
  required final pulumi.Input<String> serverHostname,

  /// Subdirectory to perform actions as source or destination. Should be exported by the NFS server.
  required final pulumi.Input<String> subdirectory,

  /// Key-value pairs of resource tags to assign to the DataSync Location. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The user who can mount the share and has file and folder permissions in the SMB share.
  required final pulumi.Input<String> user,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentArns': agentArns,
      'domain': ?domain,
      'mountOptions':
          ?pulumi.Input.mapOptionalInputValue<
            LocationSmbMountOptions,
            Map<String, dynamic>
          >(mountOptions, (value) => value.toMap()),
      'password': password,
      'region': ?region,
      'serverHostname': serverHostname,
      'subdirectory': subdirectory,
      'tags': ?tags,
      'user': user,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentArns: pulumi.decodeInput(
        map['agentArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      domain: pulumi.decodeOptionalInput(map['domain'], pulumi.decodeString),
      mountOptions: pulumi.decodeOptionalObjectInput(
        map['mountOptions'],
        LocationSmbMountOptions.fromMap,
      ),
      password: pulumi.decodeInput(map['password'], pulumi.decodeString),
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
      user: pulumi.decodeInput(map['user'], pulumi.decodeString),
    );
  }
}
