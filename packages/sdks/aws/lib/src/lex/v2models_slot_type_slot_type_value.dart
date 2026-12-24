// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'v2models_slot_type_slot_type_value_sample_value.dart';
import 'v2models_slot_type_slot_type_value_synonym.dart';

class const V2modelsSlotTypeSlotTypeValue({
  /// Value of the slot type entry.
  /// See `sampleValue` argument reference below.
  final pulumi.Input<List<V2modelsSlotTypeSlotTypeValueSampleValue>?>?
  sampleValues,

  /// A list of additional values related to the slot type entry.
  /// See `synonyms` argument reference below.
  final pulumi.Input<List<V2modelsSlotTypeSlotTypeValueSynonym>?>? synonyms,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sampleValues':
          ?pulumi.Input.mapOptionalInputValue<
            List<V2modelsSlotTypeSlotTypeValueSampleValue>,
            List<Map<String, dynamic>>
          >(
            sampleValues,
            (value) =>
                pulumi.Input.encodeList<
                  V2modelsSlotTypeSlotTypeValueSampleValue,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'synonyms':
          ?pulumi.Input.mapOptionalInputValue<
            List<V2modelsSlotTypeSlotTypeValueSynonym>,
            List<Map<String, dynamic>>
          >(
            synonyms,
            (value) =>
                pulumi.Input.encodeList<
                  V2modelsSlotTypeSlotTypeValueSynonym,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sampleValues: pulumi.decodeOptionalInput(
        map['sampleValues'],
        (value) => pulumi.decodeObjectList(
          value,
          V2modelsSlotTypeSlotTypeValueSampleValue.fromMap,
        ),
      ),
      synonyms: pulumi.decodeOptionalInput(
        map['synonyms'],
        (value) => pulumi.decodeObjectList(
          value,
          V2modelsSlotTypeSlotTypeValueSynonym.fromMap,
        ),
      ),
    );
  }
}
