// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'location_fsx_ontap_file_system_protocol.dart';

/// Input properties used for looking up and filtering LocationFsxOntapFileSystem resources.
class const LocationFsxOntapFileSystemState({
  /// ARN of the DataSync Location for the FSx Ontap File System.
  final pulumi.Input<String?>? arn,
  final pulumi.Input<String?>? creationTime,

  /// ARN of the FSx Ontap File System.
  final pulumi.Input<String?>? fsxFilesystemArn,

  /// The data transfer protocol that DataSync uses to access your Amazon FSx file system. See Protocol below.
  final pulumi.Input<LocationFsxOntapFileSystemProtocol?>? protocol,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The security groups that provide access to your file system's preferred subnet. The security groups must allow outbbound traffic on the following ports (depending on the protocol you use):
  /// * Network File System (NFS): TCP ports 111, 635, and 2049
  /// * Server Message Block (SMB): TCP port 445
  final pulumi.Input<List<String>?>? securityGroupArns,

  /// The ARN of the SVM in your file system where you want to copy data to of from.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? storageVirtualMachineArn,

  /// Path to the file share in the SVM where you'll copy your data. You can specify a junction path (also known as a mount point), qtree path (for NFS file shares), or share name (for SMB file shares) (e.g. `/vol1`, `/vol1/tree1`, `share1`).
  final pulumi.Input<String?>? subdirectory,

  /// Key-value pairs of resource tags to assign to the DataSync Location. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// URI of the FSx ONTAP file system location
  final pulumi.Input<String?>? uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'creationTime': ?creationTime,
      'fsxFilesystemArn': ?fsxFilesystemArn,
      'protocol':
          ?pulumi.Input.mapOptionalInputValue<
            LocationFsxOntapFileSystemProtocol,
            Map<String, dynamic>
          >(protocol, (value) => value.toMap()),
      'region': ?region,
      'securityGroupArns': ?securityGroupArns,
      'storageVirtualMachineArn': ?storageVirtualMachineArn,
      'subdirectory': ?subdirectory,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'uri': ?uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      creationTime: pulumi.decodeOptionalInput(
        map['creationTime'],
        pulumi.decodeString,
      ),
      fsxFilesystemArn: pulumi.decodeOptionalInput(
        map['fsxFilesystemArn'],
        pulumi.decodeString,
      ),
      protocol: pulumi.decodeOptionalObjectInput(
        map['protocol'],
        LocationFsxOntapFileSystemProtocol.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      securityGroupArns: pulumi.decodeOptionalInput(
        map['securityGroupArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      storageVirtualMachineArn: pulumi.decodeOptionalInput(
        map['storageVirtualMachineArn'],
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
