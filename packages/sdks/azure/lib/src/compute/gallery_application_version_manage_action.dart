// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GalleryApplicationVersionManageAction({
  /// The command to install the Gallery Application. Changing this forces a new resource to be created.
  required final pulumi.Input<String> install,

  /// The command to remove the Gallery Application. Changing this forces a new resource to be created.
  required final pulumi.Input<String> remove,

  /// The command to update the Gallery Application. Changing this forces a new resource to be created.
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
