// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Tag filter information for the VM.
class const TagSettingsPropertiesResponse({
  /// Filter VMs by Any or All specified tags.
  final pulumi.Input<String?>? filterOperator,

  /// Dictionary of tags with its list of values.
  final pulumi.Input<Map<String, List<String>>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'filterOperator': ?filterOperator, 'tags': ?tags};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filterOperator: pulumi.decodeOptionalInput(
        map['filterOperator'],
        pulumi.decodeString,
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
