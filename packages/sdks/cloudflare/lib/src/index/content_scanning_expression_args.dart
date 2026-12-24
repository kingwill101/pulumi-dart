// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'content_scanning_expression_body.dart';

/// {@template pulumi_index_content_scanning_expression_content_scanning_expression_args_doc}
/// The set of arguments for ContentScanningExpression.
/// {@endtemplate}
/// {@macro pulumi_index_content_scanning_expression_content_scanning_expression_args_doc}
class const ContentScanningExpressionArgs({
  required final pulumi.Input<List<ContentScanningExpressionBody>> bodies,

  /// Defines the custom content extraction expression used to reach content objects in the request.
  final pulumi.Input<String?>? payload,

  /// Defines an identifier.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bodies':
          pulumi.Input.mapInputValue<
            List<ContentScanningExpressionBody>,
            List<Map<String, dynamic>>
          >(
            bodies,
            (value) =>
                pulumi.Input.encodeList<
                  ContentScanningExpressionBody,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'payload': ?payload,
      'zoneId': zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bodies: pulumi.decodeInput(
        map['bodies'],
        (value) => pulumi.decodeObjectList(
          value,
          ContentScanningExpressionBody.fromMap,
        ),
      ),
      payload: pulumi.decodeOptionalInput(map['payload'], pulumi.decodeString),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
