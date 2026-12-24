// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'content_scanning_expression_body.dart';

/// Input properties used for looking up and filtering ContentScanningExpression resources.
class const ContentScanningExpressionState({
  final pulumi.Input<List<ContentScanningExpressionBody>?>? bodies,

  /// Defines the custom content extraction expression used to reach content objects in the request.
  final pulumi.Input<String?>? payload,

  /// Defines an identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bodies':
          ?pulumi.Input.mapOptionalInputValue<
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
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bodies: pulumi.decodeOptionalInput(
        map['bodies'],
        (value) => pulumi.decodeObjectList(
          value,
          ContentScanningExpressionBody.fromMap,
        ),
      ),
      payload: pulumi.decodeOptionalInput(map['payload'], pulumi.decodeString),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
