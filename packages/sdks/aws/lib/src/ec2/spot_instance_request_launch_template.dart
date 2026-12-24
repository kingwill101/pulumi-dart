// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SpotInstanceRequestLaunchTemplate({
  /// ID of the launch template. Conflicts with `name`.
  final pulumi.Input<String?>? id,

  /// Name of the launch template. Conflicts with `id`.
  final pulumi.Input<String?>? name,

  /// Template version. Can be a specific version number, `$Latest` or `$Default`. The default value is `$Default`.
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
