// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'simple_filter_response.dart';
import 'target_reference_response.dart';

/// Model that represents a list selector.
class const ListSelectorResponse({
  /// Model that represents available filter types that can be applied to a targets list.
  final pulumi.Input<SimpleFilterResponse?>? filter,

  /// String of the selector ID.
  required final pulumi.Input<String> id,

  /// List of Target references.
  required final pulumi.Input<List<TargetReferenceResponse>> targets,

  /// Enum of the selector type.
  /// Expected value is 'List'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            SimpleFilterResponse,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'id': id,
      'targets':
          pulumi.Input.mapInputValue<
            List<TargetReferenceResponse>,
            List<Map<String, dynamic>>
          >(
            targets,
            (value) =>
                pulumi.Input.encodeList<
                  TargetReferenceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        SimpleFilterResponse.fromMap,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      targets: pulumi.decodeInput(
        map['targets'],
        (value) =>
            pulumi.decodeObjectList(value, TargetReferenceResponse.fromMap),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
