// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_rule_set_exception_response.dart';

/// Defines the list of exceptions for the managed rule sets.
class const ManagedRuleSetExceptionListResponse({
  /// List of exceptions.
  final pulumi.Input<List<ManagedRuleSetExceptionResponse>?>? exceptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exceptions':
          ?pulumi.Input.mapOptionalInputValue<
            List<ManagedRuleSetExceptionResponse>,
            List<Map<String, dynamic>>
          >(
            exceptions,
            (value) =>
                pulumi.Input.encodeList<
                  ManagedRuleSetExceptionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exceptions: pulumi.decodeOptionalInput(
        map['exceptions'],
        (value) => pulumi.decodeObjectList(
          value,
          ManagedRuleSetExceptionResponse.fromMap,
        ),
      ),
    );
  }
}
