// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datasync_location_fsx_windows_location_fsx_windows_args_doc}
/// The set of arguments for LocationFsxWindows.
/// {@endtemplate}
/// {@macro pulumi_datasync_location_fsx_windows_location_fsx_windows_args_doc}
class const LocationFsxWindowsArgs({
  /// The name of the Windows domain that the FSx for Windows server belongs to.
  final pulumi.Input<String?>? domain,

  /// ARN for the FSx for Windows file system.
  required final pulumi.Input<String> fsxFilesystemArn,

  /// The password of the user who has the permissions to access files and folders in the FSx for Windows file system.
  required final pulumi.Input<String> password,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARNs of the security groups that are to use to configure the FSx for Windows file system.
  required final pulumi.Input<List<String>> securityGroupArns,

  /// Subdirectory to perform actions as source or destination.
  final pulumi.Input<String?>? subdirectory,

  /// Key-value pairs of resource tags to assign to the DataSync Location. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The user who has the permissions to access files and folders in the FSx for Windows file system.
  required final pulumi.Input<String> user,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domain': ?domain,
      'fsxFilesystemArn': fsxFilesystemArn,
      'password': password,
      'region': ?region,
      'securityGroupArns': securityGroupArns,
      'subdirectory': ?subdirectory,
      'tags': ?tags,
      'user': user,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domain: pulumi.decodeOptionalInput(map['domain'], pulumi.decodeString),
      fsxFilesystemArn: pulumi.decodeInput(
        map['fsxFilesystemArn'],
        pulumi.decodeString,
      ),
      password: pulumi.decodeInput(map['password'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      securityGroupArns: pulumi.decodeInput(
        map['securityGroupArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      subdirectory: pulumi.decodeOptionalInput(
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
