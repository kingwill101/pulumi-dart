// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'access_level_custom_expr.dart';

class const AccessLevelCustom({
  /// Represents a textual expression in the Common Expression Language (CEL) syntax. CEL is a C-like expression language.
  /// This page details the objects and attributes that are used to the build the CEL expressions for
  /// custom access levels - https://cloud.google.com/access-context-manager/docs/custom-access-level-spec.
  /// Structure is documented below.
  required final pulumi.Input<AccessLevelCustomExpr> expr,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expr':
          pulumi.Input.mapInputValue<
            AccessLevelCustomExpr,
            Map<String, dynamic>
          >(expr, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expr: pulumi.decodeObjectInput(
        map['expr'],
        AccessLevelCustomExpr.fromMap,
      ),
    );
  }
}
