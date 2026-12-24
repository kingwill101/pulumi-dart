// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const UserArtifactManageResponse({
  /// Required. The path and arguments to install the gallery application. This is limited to 4096 characters.
  required final pulumi.Input<String> install,

  /// Required. The path and arguments to remove the gallery application. This is limited to 4096 characters.
  required final pulumi.Input<String> remove,

  /// Optional. The path and arguments to update the gallery application. If not present, then update operation will invoke remove command on the previous version and install command on the current version of the gallery application. This is limited to 4096 characters.
  final pulumi.Input<String?>? update,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'install': install,
      'remove': remove,
      'update': ?update,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      install: pulumi.decodeInput(map['install'], pulumi.decodeString),
      remove: pulumi.decodeInput(map['remove'], pulumi.decodeString),
      update: pulumi.decodeOptionalInput(map['update'], pulumi.decodeString),
    );
  }
}
