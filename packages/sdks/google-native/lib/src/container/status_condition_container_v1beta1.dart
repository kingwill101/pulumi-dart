// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'status_condition_canonical_code_container_v1beta1.dart';
import 'status_condition_code_container_v1beta1.dart';

/// StatusCondition describes why a cluster or a node pool has a certain status (e.g., ERROR or DEGRADED).
class const StatusConditionContainerV1beta1({
  /// Canonical code of the condition.
  final pulumi.Input<StatusConditionCanonicalCodeContainerV1beta1?>?
  canonicalCode,

  /// Machine-friendly representation of the condition Deprecated. Use canonical_code instead.
  final pulumi.Input<StatusConditionCodeContainerV1beta1?>? code,

  /// Human-friendly representation of the condition
  final pulumi.Input<String?>? message,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'canonicalCode':
          ?pulumi.Input.mapOptionalInputValue<
            StatusConditionCanonicalCodeContainerV1beta1,
            String
          >(canonicalCode, (value) => value.wireValue),
      'code':
          ?pulumi.Input.mapOptionalInputValue<
            StatusConditionCodeContainerV1beta1,
            String
          >(code, (value) => value.wireValue),
      'message': ?message,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      canonicalCode: pulumi.decodeEnumOptionalInput(
        map['canonicalCode'],
        StatusConditionCanonicalCodeContainerV1beta1.fromValue,
      ),
      code: pulumi.decodeEnumOptionalInput(
        map['code'],
        StatusConditionCodeContainerV1beta1.fromValue,
      ),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
    );
  }
}
