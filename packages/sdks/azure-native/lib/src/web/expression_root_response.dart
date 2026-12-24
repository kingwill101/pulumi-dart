// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_resource_error_info_response.dart';
import 'expression_response.dart';

/// The expression root.
class const ExpressionRootResponse({
  /// The azure resource error info.
  final pulumi.Input<AzureResourceErrorInfoResponse?>? error,

  /// The path.
  final pulumi.Input<String?>? path,

  /// The sub expressions.
  final pulumi.Input<List<ExpressionResponse>?>? subexpressions,

  /// The text.
  final pulumi.Input<String?>? text,

  /// Anything
  final pulumi.Input<dynamic>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'error':
          ?pulumi.Input.mapOptionalInputValue<
            AzureResourceErrorInfoResponse,
            Map<String, dynamic>
          >(error, (value) => value.toMap()),
      'path': ?path,
      'subexpressions':
          ?pulumi.Input.mapOptionalInputValue<
            List<ExpressionResponse>,
            List<Map<String, dynamic>>
          >(
            subexpressions,
            (value) =>
                pulumi.Input.encodeList<
                  ExpressionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'text': ?text,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      error: pulumi.decodeOptionalObjectInput(
        map['error'],
        AzureResourceErrorInfoResponse.fromMap,
      ),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      subexpressions: pulumi.decodeOptionalInput(
        map['subexpressions'],
        (value) => pulumi.decodeObjectList(value, ExpressionResponse.fromMap),
      ),
      text: pulumi.decodeOptionalInput(map['text'], pulumi.decodeString),
      value: pulumi.decodeOptionalInput(map['value'], (value) => value),
    );
  }
}
