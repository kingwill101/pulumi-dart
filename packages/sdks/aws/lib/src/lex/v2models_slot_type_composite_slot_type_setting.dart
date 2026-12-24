// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'v2models_slot_type_composite_slot_type_setting_sub_slot.dart';

class const V2modelsSlotTypeCompositeSlotTypeSetting({
  /// Sub slots in the composite slot.
  /// See `subSlots` argument reference below.
  final pulumi.Input<List<V2modelsSlotTypeCompositeSlotTypeSettingSubSlot>?>?
  subSlots,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'subSlots':
          ?pulumi.Input.mapOptionalInputValue<
            List<V2modelsSlotTypeCompositeSlotTypeSettingSubSlot>,
            List<Map<String, dynamic>>
          >(
            subSlots,
            (value) =>
                pulumi.Input.encodeList<
                  V2modelsSlotTypeCompositeSlotTypeSettingSubSlot,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      subSlots: pulumi.decodeOptionalInput(
        map['subSlots'],
        (value) => pulumi.decodeObjectList(
          value,
          V2modelsSlotTypeCompositeSlotTypeSettingSubSlot.fromMap,
        ),
      ),
    );
  }
}
