// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes a field reference within a MongoDB shard key
class const MongoDbShardKeyFieldResponse({
  /// The name of the field
  required final pulumi.Input<String> name,

  /// The field ordering
  required final pulumi.Input<String> order,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'order': order};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      order: pulumi.decodeInput(map['order'], pulumi.decodeString),
    );
  }
}
