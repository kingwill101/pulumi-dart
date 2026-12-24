// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ArchiveRuleFilter({
  /// Contains comparator.
  final pulumi.Input<List<String>?>? contains,

  /// Filter criteria.
  required final pulumi.Input<String> criteria,

  /// Equals comparator.
  final pulumi.Input<List<String>?>? eqs,

  /// Boolean comparator.
  final pulumi.Input<String?>? exists,

  /// Not Equals comparator.
  final pulumi.Input<List<String>?>? neqs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contains': ?contains,
      'criteria': criteria,
      'eqs': ?eqs,
      'exists': ?exists,
      'neqs': ?neqs,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contains: pulumi.decodeOptionalInput(
        map['contains'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      criteria: pulumi.decodeInput(map['criteria'], pulumi.decodeString),
      eqs: pulumi.decodeOptionalInput(
        map['eqs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      exists: pulumi.decodeOptionalInput(map['exists'], pulumi.decodeString),
      neqs: pulumi.decodeOptionalInput(
        map['neqs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
