// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PartitionStorageDescriptorColumn({
  /// Free-form text comment.
  final pulumi.Input<String?>? comment,

  /// Name of the Column.
  required final pulumi.Input<String> name,

  /// Datatype of data in the Column.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'comment': ?comment, 'name': name, 'type': ?type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      comment: pulumi.decodeOptionalInput(map['comment'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
