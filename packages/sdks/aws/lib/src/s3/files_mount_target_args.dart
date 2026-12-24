// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'files_mount_target_timeouts.dart';

/// {@template pulumi_s3_files_mount_target_files_mount_target_args_doc}
/// The set of arguments for FilesMountTarget.
/// {@endtemplate}
/// {@macro pulumi_s3_files_mount_target_files_mount_target_args_doc}
class const FilesMountTargetArgs({
  /// File system ID. Changing this value forces replacement.
  required final pulumi.Input<String> fileSystemId,

  /// IP address type.
  final pulumi.Input<String?>? ipAddressType,

  /// IPv4 address.
  final pulumi.Input<String?>? ipv4Address,

  /// IPv6 address.
  final pulumi.Input<String?>? ipv6Address,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Security group IDs.
  final pulumi.Input<List<String>?>? securityGroups,

  /// Subnet ID. Changing this value forces replacement.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> subnetId,
  final pulumi.Input<FilesMountTargetTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fileSystemId': fileSystemId,
      'ipAddressType': ?ipAddressType,
      'ipv4Address': ?ipv4Address,
      'ipv6Address': ?ipv6Address,
      'region': ?region,
      'securityGroups': ?securityGroups,
      'subnetId': subnetId,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            FilesMountTargetTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fileSystemId: pulumi.decodeInput(
        map['fileSystemId'],
        pulumi.decodeString,
      ),
      ipAddressType: pulumi.decodeOptionalInput(
        map['ipAddressType'],
        pulumi.decodeString,
      ),
      ipv4Address: pulumi.decodeOptionalInput(
        map['ipv4Address'],
        pulumi.decodeString,
      ),
      ipv6Address: pulumi.decodeOptionalInput(
        map['ipv6Address'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      securityGroups: pulumi.decodeOptionalInput(
        map['securityGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      subnetId: pulumi.decodeInput(map['subnetId'], pulumi.decodeString),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        FilesMountTargetTimeouts.fromMap,
      ),
    );
  }
}
