// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'apply_hash.dart';
import 'assign_specific_value.dart';
import 'double_comparison_filter.dart';
import 'int_comparison_filter.dart';
import 'round_to_scale.dart';
import 'value_list_filter.dart';

/// Description of data transformation during migration as part of the ConditionalColumnSetValue.
class const ValueTransformation({
  /// Optional. Applies a hash function on the data
  final pulumi.Input<ApplyHash?>? applyHash,

  /// Optional. Set to max_value - if integer or numeric, will use int.maxvalue, etc
  final pulumi.Input<Map<String, dynamic>?>? assignMaxValue,

  /// Optional. Set to min_value - if integer or numeric, will use int.minvalue, etc
  final pulumi.Input<Map<String, dynamic>?>? assignMinValue,

  /// Optional. Set to null
  final pulumi.Input<Map<String, dynamic>?>? assignNull,

  /// Optional. Set to a specific value (value is converted to fit the target data type)
  final pulumi.Input<AssignSpecificValue?>? assignSpecificValue,

  /// Optional. Filter on relation between source value and compare value of type double.
  final pulumi.Input<DoubleComparisonFilter?>? doubleComparison,

  /// Optional. Filter on relation between source value and compare value of type integer.
  final pulumi.Input<IntComparisonFilter?>? intComparison,

  /// Optional. Value is null
  final pulumi.Input<Map<String, dynamic>?>? isNull,

  /// Optional. Allows the data to change scale
  final pulumi.Input<RoundToScale?>? roundScale,

  /// Optional. Value is found in the specified list.
  final pulumi.Input<ValueListFilter?>? valueList,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applyHash':
          ?pulumi.Input.mapOptionalInputValue<ApplyHash, Map<String, dynamic>>(
            applyHash,
            (value) => value.toMap(),
          ),
      'assignMaxValue': ?assignMaxValue,
      'assignMinValue': ?assignMinValue,
      'assignNull': ?assignNull,
      'assignSpecificValue':
          ?pulumi.Input.mapOptionalInputValue<
            AssignSpecificValue,
            Map<String, dynamic>
          >(assignSpecificValue, (value) => value.toMap()),
      'doubleComparison':
          ?pulumi.Input.mapOptionalInputValue<
            DoubleComparisonFilter,
            Map<String, dynamic>
          >(doubleComparison, (value) => value.toMap()),
      'intComparison':
          ?pulumi.Input.mapOptionalInputValue<
            IntComparisonFilter,
            Map<String, dynamic>
          >(intComparison, (value) => value.toMap()),
      'isNull': ?isNull,
      'roundScale':
          ?pulumi.Input.mapOptionalInputValue<
            RoundToScale,
            Map<String, dynamic>
          >(roundScale, (value) => value.toMap()),
      'valueList':
          ?pulumi.Input.mapOptionalInputValue<
            ValueListFilter,
            Map<String, dynamic>
          >(valueList, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applyHash: pulumi.decodeOptionalObjectInput(
        map['applyHash'],
        ApplyHash.fromMap,
      ),
      assignMaxValue: pulumi.decodeOptionalInput(
        map['assignMaxValue'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      assignMinValue: pulumi.decodeOptionalInput(
        map['assignMinValue'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      assignNull: pulumi.decodeOptionalInput(
        map['assignNull'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      assignSpecificValue: pulumi.decodeOptionalObjectInput(
        map['assignSpecificValue'],
        AssignSpecificValue.fromMap,
      ),
      doubleComparison: pulumi.decodeOptionalObjectInput(
        map['doubleComparison'],
        DoubleComparisonFilter.fromMap,
      ),
      intComparison: pulumi.decodeOptionalObjectInput(
        map['intComparison'],
        IntComparisonFilter.fromMap,
      ),
      isNull: pulumi.decodeOptionalInput(
        map['isNull'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      roundScale: pulumi.decodeOptionalObjectInput(
        map['roundScale'],
        RoundToScale.fromMap,
      ),
      valueList: pulumi.decodeOptionalObjectInput(
        map['valueList'],
        ValueListFilter.fromMap,
      ),
    );
  }
}
