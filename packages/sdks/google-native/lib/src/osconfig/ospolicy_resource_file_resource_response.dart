// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ospolicy_resource_file_response.dart';

/// A resource that manages the state of a file.
class const OSPolicyResourceFileResourceResponse({
  /// A a file with this content. The size of the content is limited to 32KiB.
  required final pulumi.Input<String> content,

  /// A remote or local source.
  required final pulumi.Input<OSPolicyResourceFileResponse> file,

  /// The absolute path of the file within the VM.
  required final pulumi.Input<String> path,

  /// Consists of three octal digits which represent, in order, the permissions of the owner, group, and other users for the file (similarly to the numeric mode used in the linux chmod utility). Each digit represents a three bit number with the 4 bit corresponding to the read permissions, the 2 bit corresponds to the write bit, and the one bit corresponds to the execute permission. Default behavior is 755. Below are some examples of permissions and their associated values: read, write, and execute: 7 read and execute: 5 read and write: 6 read only: 4
  required final pulumi.Input<String> permissions,

  /// Desired state of the file.
  required final pulumi.Input<String> state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'content': content,
      'file':
          pulumi.Input.mapInputValue<
            OSPolicyResourceFileResponse,
            Map<String, dynamic>
          >(file, (value) => value.toMap()),
      'path': path,
      'permissions': permissions,
      'state': state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      content: pulumi.decodeInput(map['content'], pulumi.decodeString),
      file: pulumi.decodeObjectInput(
        map['file'],
        OSPolicyResourceFileResponse.fromMap,
      ),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      permissions: pulumi.decodeInput(map['permissions'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
    );
  }
}
