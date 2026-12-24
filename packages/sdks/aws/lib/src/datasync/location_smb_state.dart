// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'location_smb_mount_options.dart';

/// Input properties used for looking up and filtering LocationSmb resources.
class const LocationSmbState({
  /// A list of DataSync Agent ARNs with which this location will be associated.
  final pulumi.Input<List<String>?>? agentArns,

  /// ARN of the DataSync Location.
  final pulumi.Input<String?>? arn,

  /// The name of the Windows domain the SMB server belongs to.
  final pulumi.Input<String?>? domain,

  /// Configuration block containing mount options used by DataSync to access the SMB Server. Can be `AUTOMATIC`, `SMB2`, or `SMB3`.
  final pulumi.Input<LocationSmbMountOptions?>? mountOptions,

  /// The password of the user who can mount the share and has file permissions in the SMB.
  final pulumi.Input<String?>? password,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Specifies the IP address or DNS name of the SMB server. The DataSync Agent(s) use this to mount the SMB share.
  final pulumi.Input<String?>? serverHostname,

  /// Subdirectory to perform actions as source or destination. Should be exported by the NFS server.
  final pulumi.Input<String?>? subdirectory,

  /// Key-value pairs of resource tags to assign to the DataSync Location. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<String?>? uri,

  /// The user who can mount the share and has file and folder permissions in the SMB share.
  final pulumi.Input<String?>? user,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentArns': ?agentArns,
      'arn': ?arn,
      'domain': ?domain,
      'mountOptions':
          ?pulumi.Input.mapOptionalInputValue<
            LocationSmbMountOptions,
            Map<String, dynamic>
          >(mountOptions, (value) => value.toMap()),
      'password': ?password,
      'region': ?region,
      'serverHostname': ?serverHostname,
      'subdirectory': ?subdirectory,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'uri': ?uri,
      'user': ?user,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentArns: pulumi.decodeOptionalInput(
        map['agentArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      domain: pulumi.decodeOptionalInput(map['domain'], pulumi.decodeString),
      mountOptions: pulumi.decodeOptionalObjectInput(
        map['mountOptions'],
        LocationSmbMountOptions.fromMap,
      ),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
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
      user: pulumi.decodeOptionalInput(map['user'], pulumi.decodeString),
    );
  }
}
