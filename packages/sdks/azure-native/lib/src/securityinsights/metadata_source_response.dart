// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The original source of the content item, where it comes from.
class const MetadataSourceResponse({
  /// Source type of the content
  required final pulumi.Input<String> kind,

  /// Name of the content source.  The repo name, solution name, LA workspace name etc.
  final pulumi.Input<String?>? name,

  /// ID of the content source.  The solution ID, workspace ID, etc
  final pulumi.Input<String?>? sourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kind': kind,
      'name': ?name,
      'sourceId': ?sourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      sourceId: pulumi.decodeOptionalInput(
        map['sourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
