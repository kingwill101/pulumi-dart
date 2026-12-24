// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tag_operators.dart';

/// Tag filter information for the VM.
class const TagSettingsProperties({
  /// Filter VMs by Any or All specified tags.
  final pulumi.Input<TagOperators?>? filterOperator,

  /// Dictionary of tags with its list of values.
  final pulumi.Input<Map<String, List<String>>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filterOperator':
          ?pulumi.Input.mapOptionalInputValue<TagOperators, String>(
            filterOperator,
            (value) => value.wireValue,
          ),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filterOperator: pulumi.decodeEnumOptionalInput(
        map['filterOperator'],
        TagOperators.fromValue,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(
          value,
          (value) => pulumi.decodeList(value, pulumi.decodeString),
        ),
      ),
    );
  }
}
