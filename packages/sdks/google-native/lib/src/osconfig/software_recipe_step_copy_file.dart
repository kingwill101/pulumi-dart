// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Copies the artifact to the specified path on the instance.
class const SoftwareRecipeStepCopyFile({
  /// The id of the relevant artifact in the recipe.
  required final pulumi.Input<String> artifactId,

  /// The absolute path on the instance to put the file.
  required final pulumi.Input<String> destination,

  /// Whether to allow this step to overwrite existing files. If this is false and the file already exists the file is not overwritten and the step is considered a success. Defaults to false.
  final pulumi.Input<bool?>? overwrite,

  /// Consists of three octal digits which represent, in order, the permissions of the owner, group, and other users for the file (similarly to the numeric mode used in the linux chmod utility). Each digit represents a three bit number with the 4 bit corresponding to the read permissions, the 2 bit corresponds to the write bit, and the one bit corresponds to the execute permission. Default behavior is 755. Below are some examples of permissions and their associated values: read, write, and execute: 7 read and execute: 5 read and write: 6 read only: 4
  final pulumi.Input<String?>? permissions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'artifactId': artifactId,
      'destination': destination,
      'overwrite': ?overwrite,
      'permissions': ?permissions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      artifactId: pulumi.decodeInput(map['artifactId'], pulumi.decodeString),
      destination: pulumi.decodeInput(map['destination'], pulumi.decodeString),
      overwrite: pulumi.decodeOptionalInput(
        map['overwrite'],
        pulumi.decodeBool,
      ),
      permissions: pulumi.decodeOptionalInput(
        map['permissions'],
        pulumi.decodeString,
      ),
    );
  }
}
