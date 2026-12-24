// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'simple_filter.dart';
import 'target_reference.dart';

/// Model that represents a list selector.
class const ListSelector({
  /// Model that represents available filter types that can be applied to a targets list.
  final pulumi.Input<SimpleFilter?>? filter,

  /// String of the selector ID.
  required final pulumi.Input<String> id,

  /// List of Target references.
  required final pulumi.Input<List<TargetReference>> targets,

  /// Enum of the selector type.
  /// Expected value is 'List'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            SimpleFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'id': id,
      'targets':
          pulumi.Input.mapInputValue<
            List<TargetReference>,
            List<Map<String, dynamic>>
          >(
            targets,
            (value) =>
                pulumi.Input.encodeList<TargetReference, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        SimpleFilter.fromMap,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      targets: pulumi.decodeInput(
        map['targets'],
        (value) => pulumi.decodeObjectList(value, TargetReference.fromMap),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
