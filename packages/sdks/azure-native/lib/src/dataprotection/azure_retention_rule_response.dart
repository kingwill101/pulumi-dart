// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'source_life_cycle_response.dart';

/// Azure retention rule
class const AzureRetentionRuleResponse({
  final pulumi.Input<bool?>? isDefault,
  required final pulumi.Input<List<SourceLifeCycleResponse>> lifecycles,
  required final pulumi.Input<String> name,

  /// Expected value is 'AzureRetentionRule'.
  required final pulumi.Input<String> objectType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'isDefault': ?isDefault,
      'lifecycles':
          pulumi.Input.mapInputValue<
            List<SourceLifeCycleResponse>,
            List<Map<String, dynamic>>
          >(
            lifecycles,
            (value) =>
                pulumi.Input.encodeList<
                  SourceLifeCycleResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'objectType': objectType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isDefault: pulumi.decodeOptionalInput(
        map['isDefault'],
        pulumi.decodeBool,
      ),
      lifecycles: pulumi.decodeInput(
        map['lifecycles'],
        (value) =>
            pulumi.decodeObjectList(value, SourceLifeCycleResponse.fromMap),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      objectType: pulumi.decodeInput(map['objectType'], pulumi.decodeString),
    );
  }
}
