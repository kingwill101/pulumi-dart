// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GameServerGroupLaunchTemplate({
  /// Unique identifier for an existing EC2 launch template.
  final pulumi.Input<String?>? id,

  /// Readable identifier for an existing EC2 launch template.
  final pulumi.Input<String?>? name,

  /// Version of the EC2 launch template to use. If none is set, the default is the first version created.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': ?id, 'name': ?name, 'version': ?version};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
