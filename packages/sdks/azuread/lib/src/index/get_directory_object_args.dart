// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_directory_object_get_directory_object_args_doc}
/// Arguments for getDirectoryObject.
/// {@endtemplate}
/// {@macro pulumi_index_get_directory_object_get_directory_object_args_doc}
class const GetDirectoryObjectArgs({
  /// Specifies the Object ID of the directory object to look up.
  required final pulumi.Input<String> objectId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'objectId': objectId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      objectId: pulumi.decodeInput(map['objectId'], pulumi.decodeString),
    );
  }
}
