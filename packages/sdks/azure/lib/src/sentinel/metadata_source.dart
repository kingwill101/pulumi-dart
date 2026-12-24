// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MetadataSource({
  /// The id of the content source, the solution ID, Log Analytics Workspace name etc.
  final pulumi.Input<String?>? id,

  /// The kind of the content source. Possible values are `Community`, `LocalWorkspace`, `Solution` and `SourceRepository`.
  required final pulumi.Input<String> kind,

  /// The name of the content source, repo name, solution name, Log Analytics Workspace name, etc.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': ?id, 'kind': kind, 'name': ?name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
