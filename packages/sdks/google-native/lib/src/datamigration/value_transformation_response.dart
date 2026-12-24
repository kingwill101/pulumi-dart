// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'apply_hash_response.dart';
import 'assign_specific_value_response.dart';
import 'double_comparison_filter_response.dart';
import 'int_comparison_filter_response.dart';
import 'round_to_scale_response.dart';
import 'value_list_filter_response.dart';

/// Description of data transformation during migration as part of the ConditionalColumnSetValue.
class const ValueTransformationResponse({
  /// Optional. Applies a hash function on the data
  required final pulumi.Input<ApplyHashResponse> applyHash,

  /// Optional. Set to max_value - if integer or numeric, will use int.maxvalue, etc
  required final pulumi.Input<Map<String, dynamic>> assignMaxValue,

  /// Optional. Set to min_value - if integer or numeric, will use int.minvalue, etc
  required final pulumi.Input<Map<String, dynamic>> assignMinValue,

  /// Optional. Set to null
  required final pulumi.Input<Map<String, dynamic>> assignNull,

  /// Optional. Set to a specific value (value is converted to fit the target data type)
  required final pulumi.Input<AssignSpecificValueResponse> assignSpecificValue,

  /// Optional. Filter on relation between source value and compare value of type double.
  required final pulumi.Input<DoubleComparisonFilterResponse> doubleComparison,

  /// Optional. Filter on relation between source value and compare value of type integer.
  required final pulumi.Input<IntComparisonFilterResponse> intComparison,

  /// Optional. Value is null
  required final pulumi.Input<Map<String, dynamic>> isNull,

  /// Optional. Allows the data to change scale
  required final pulumi.Input<RoundToScaleResponse> roundScale,

  /// Optional. Value is found in the specified list.
  required final pulumi.Input<ValueListFilterResponse> valueList,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applyHash':
          pulumi.Input.mapInputValue<ApplyHashResponse, Map<String, dynamic>>(
            applyHash,
            (value) => value.toMap(),
          ),
      'assignMaxValue': assignMaxValue,
      'assignMinValue': assignMinValue,
      'assignNull': assignNull,
      'assignSpecificValue':
          pulumi.Input.mapInputValue<
            AssignSpecificValueResponse,
            Map<String, dynamic>
          >(assignSpecificValue, (value) => value.toMap()),
      'doubleComparison':
          pulumi.Input.mapInputValue<
            DoubleComparisonFilterResponse,
            Map<String, dynamic>
          >(doubleComparison, (value) => value.toMap()),
      'intComparison':
          pulumi.Input.mapInputValue<
            IntComparisonFilterResponse,
            Map<String, dynamic>
          >(intComparison, (value) => value.toMap()),
      'isNull': isNull,
      'roundScale':
          pulumi.Input.mapInputValue<
            RoundToScaleResponse,
            Map<String, dynamic>
          >(roundScale, (value) => value.toMap()),
      'valueList':
          pulumi.Input.mapInputValue<
            ValueListFilterResponse,
            Map<String, dynamic>
          >(valueList, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applyHash: pulumi.decodeObjectInput(
        map['applyHash'],
        ApplyHashResponse.fromMap,
      ),
      assignMaxValue: pulumi.decodeInput(
        map['assignMaxValue'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      assignMinValue: pulumi.decodeInput(
        map['assignMinValue'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      assignNull: pulumi.decodeInput(
        map['assignNull'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      assignSpecificValue: pulumi.decodeObjectInput(
        map['assignSpecificValue'],
        AssignSpecificValueResponse.fromMap,
      ),
      doubleComparison: pulumi.decodeObjectInput(
        map['doubleComparison'],
        DoubleComparisonFilterResponse.fromMap,
      ),
      intComparison: pulumi.decodeObjectInput(
        map['intComparison'],
        IntComparisonFilterResponse.fromMap,
      ),
      isNull: pulumi.decodeInput(
        map['isNull'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      roundScale: pulumi.decodeObjectInput(
        map['roundScale'],
        RoundToScaleResponse.fromMap,
      ),
      valueList: pulumi.decodeObjectInput(
        map['valueList'],
        ValueListFilterResponse.fromMap,
      ),
    );
  }
}
