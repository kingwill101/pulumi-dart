// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cors_rule.dart';

/// Sets the CORS rules. You can include up to five CorsRule elements in the request.
class const CorsRules({
  /// The List of CORS rules. You can include up to five CorsRule elements in the request.
  final pulumi.Input<List<CorsRule>?>? corsRules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'corsRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<CorsRule>,
            List<Map<String, dynamic>>
          >(
            corsRules,
            (value) => pulumi.Input.encodeList<CorsRule, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      corsRules: pulumi.decodeOptionalInput(
        map['corsRules'],
        (value) => pulumi.decodeObjectList(value, CorsRule.fromMap),
      ),
    );
  }
}
