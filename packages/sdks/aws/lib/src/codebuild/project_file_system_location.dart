// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ProjectFileSystemLocation({
  /// The name used to access a file system created by Amazon EFS. CodeBuild creates an
  /// environment variable by appending the identifier in all capital letters to `CODEBUILD_`. For example, if you specify
  /// my-efs for identifier, a new environment variable is create named CODEBUILD_MY-EFS.
  final pulumi.Input<String?>? identifier,

  /// A string that specifies the location of the file system created by Amazon EFS. Its format is
  /// `efs-dns-name:/directory-path`.
  final pulumi.Input<String?>? location,

  /// The mount options for a file system created by AWS EFS.
  final pulumi.Input<String?>? mountOptions,

  /// The location in the container where you mount the file system.
  final pulumi.Input<String?>? mountPoint,

  /// The type of the file system. The one supported type is `EFS`.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identifier': ?identifier,
      'location': ?location,
      'mountOptions': ?mountOptions,
      'mountPoint': ?mountPoint,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identifier: pulumi.decodeOptionalInput(
        map['identifier'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      mountOptions: pulumi.decodeOptionalInput(
        map['mountOptions'],
        pulumi.decodeString,
      ),
      mountPoint: pulumi.decodeOptionalInput(
        map['mountPoint'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
