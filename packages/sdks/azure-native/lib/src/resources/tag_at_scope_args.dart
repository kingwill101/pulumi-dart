// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tags.dart';

/// {@template pulumi_resources_tag_at_scope_args_doc}
/// The set of arguments for TagAtScope.
/// {@endtemplate}
/// {@macro pulumi_resources_tag_at_scope_args_doc}
class const TagAtScopeArgs({
  /// The set of tags.
  required final pulumi.Input<Tags> properties,

  /// The resource scope.
  required final pulumi.Input<String> scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'properties': pulumi.Input.mapInputValue<Tags, Map<String, dynamic>>(
        properties,
        (value) => value.toMap(),
      ),
      'scope': scope,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      properties: pulumi.decodeObjectInput(map['properties'], Tags.fromMap),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
    );
  }
}
