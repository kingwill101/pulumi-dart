// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_resources_get_tag_at_scope_args_doc}
/// Arguments for getTagAtScope.
/// {@endtemplate}
/// {@macro pulumi_resources_get_tag_at_scope_args_doc}
class const GetTagAtScopeArgs({
  /// The resource scope.
  required final pulumi.Input<String> scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'scope': scope};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(scope: pulumi.decodeInput(map['scope'], pulumi.decodeString));
  }
}
