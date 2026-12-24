// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'status_condition_canonical_code.dart';
import 'status_condition_code.dart';

/// StatusCondition describes why a cluster or a node pool has a certain status (e.g., ERROR or DEGRADED).
class const StatusCondition({
  /// Canonical code of the condition.
  final pulumi.Input<StatusConditionCanonicalCode?>? canonicalCode,

  /// Machine-friendly representation of the condition Deprecated. Use canonical_code instead.
  final pulumi.Input<StatusConditionCode?>? code,

  /// Human-friendly representation of the condition
  final pulumi.Input<String?>? message,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'canonicalCode':
          ?pulumi.Input.mapOptionalInputValue<
            StatusConditionCanonicalCode,
            String
          >(canonicalCode, (value) => value.wireValue),
      'code': ?pulumi.Input.mapOptionalInputValue<StatusConditionCode, String>(
        code,
        (value) => value.wireValue,
      ),
      'message': ?message,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      canonicalCode: pulumi.decodeEnumOptionalInput(
        map['canonicalCode'],
        StatusConditionCanonicalCode.fromValue,
      ),
      code: pulumi.decodeEnumOptionalInput(
        map['code'],
        StatusConditionCode.fromValue,
      ),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
    );
  }
}
