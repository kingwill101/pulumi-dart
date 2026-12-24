// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TelemetryRuleForOrganizationRuleDestinationConfigurationCloudtrailParametersAdvancedEventSelectorFieldSelector({
  /// Match if the field value ends with one of the specified values.
  final pulumi.Input<List<String>?>? endsWiths,

  /// Match if the field value equals one of the specified values.
  final pulumi.Input<List<String>?>? equals,

  /// Name of the field to use for selection.
  required final pulumi.Input<String> field,

  /// Match if the field value does not end with one of the specified values.
  final pulumi.Input<List<String>?>? notEndsWiths,

  /// Match if the field value does not equal any of the specified values.
  final pulumi.Input<List<String>?>? notEquals,

  /// Match if the field value does not start with any of the specified values.
  final pulumi.Input<List<String>?>? notStartsWiths,

  /// Match if the field value starts with one of the specified values.
  final pulumi.Input<List<String>?>? startsWiths,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endsWiths': ?endsWiths,
      'equals': ?equals,
      'field': field,
      'notEndsWiths': ?notEndsWiths,
      'notEquals': ?notEquals,
      'notStartsWiths': ?notStartsWiths,
      'startsWiths': ?startsWiths,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endsWiths: pulumi.decodeOptionalInput(
        map['endsWiths'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      equals: pulumi.decodeOptionalInput(
        map['equals'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      field: pulumi.decodeInput(map['field'], pulumi.decodeString),
      notEndsWiths: pulumi.decodeOptionalInput(
        map['notEndsWiths'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      notEquals: pulumi.decodeOptionalInput(
        map['notEquals'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      notStartsWiths: pulumi.decodeOptionalInput(
        map['notStartsWiths'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      startsWiths: pulumi.decodeOptionalInput(
        map['startsWiths'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
