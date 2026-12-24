// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_ancestry_ancestor.dart';

/// Result data returned by getAncestry.
class const GetAncestryResult({
  /// A list of the project's ancestors. Structure is defined below.
  final List<GetAncestryAncestor>? ancestors,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The organization id.
  final String? orgId,

  /// The parent's id.
  final String? parentId,

  /// One of `"folder"` or `"organization"`.
  final String? parentType,
  final String? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ancestors': ?switch (ancestors) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetAncestryAncestor, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'orgId': ?orgId,
      'parentId': ?parentId,
      'parentType': ?parentType,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ancestors: pulumi.decodeOptional(
        map['ancestors'],
        (value) => pulumi.decodeObjectList(value, GetAncestryAncestor.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      orgId: pulumi.decodeOptional(map['orgId'], pulumi.decodeString),
      parentId: pulumi.decodeOptional(map['parentId'], pulumi.decodeString),
      parentType: pulumi.decodeOptional(map['parentType'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
    );
  }
}
