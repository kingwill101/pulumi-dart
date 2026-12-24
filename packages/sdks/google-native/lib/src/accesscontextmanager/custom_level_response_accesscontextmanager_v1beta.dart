// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'expr_response_accesscontextmanager_v1beta.dart';

/// `CustomLevel` is an `AccessLevel` using the Cloud Common Expression Language to represent the necessary conditions for the level to apply to a request. See CEL spec at: https://github.com/google/cel-spec
class const CustomLevelResponseAccesscontextmanagerV1beta({
  /// A Cloud CEL expression evaluating to a boolean.
  required final pulumi.Input<ExprResponseAccesscontextmanagerV1beta> expr,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expr':
          pulumi.Input.mapInputValue<
            ExprResponseAccesscontextmanagerV1beta,
            Map<String, dynamic>
          >(expr, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expr: pulumi.decodeObjectInput(
        map['expr'],
        ExprResponseAccesscontextmanagerV1beta.fromMap,
      ),
    );
  }
}
