// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ownership_controls_rule_response.dart';

/// Definition of OwnershipControls
class const OwnershipControlsResponse({
  /// Specifies the container element for Object Ownership rules.
  final pulumi.Input<List<OwnershipControlsRuleResponse>?>? rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
            List<OwnershipControlsRuleResponse>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  OwnershipControlsRuleResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(
          value,
          OwnershipControlsRuleResponse.fromMap,
        ),
      ),
    );
  }
}
