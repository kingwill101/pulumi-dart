// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A conversion workspace's version.
class const ConversionWorkspaceInfo({
  /// The commit ID of the conversion workspace.
  final pulumi.Input<String?>? commitId,

  /// The resource name (URI) of the conversion workspace.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'commitId': ?commitId, 'name': ?name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      commitId: pulumi.decodeOptionalInput(
        map['commitId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
