// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'v2models_slot_sub_slot_setting_slot_specification_value_elicitation_setting.dart';

class const V2modelsSlotSubSlotSettingSlotSpecification({
  required final pulumi.Input<String> mapBlockKey,

  /// Unique identifier assigned to the slot type.
  required final pulumi.Input<String> slotTypeId,

  /// Elicitation setting details for constituent sub slots of a composite slot.
  /// See the `valueElicitationSetting` argument reference below.
  final pulumi.Input<
    List<V2modelsSlotSubSlotSettingSlotSpecificationValueElicitationSetting>?
  >?
  valueElicitationSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mapBlockKey': mapBlockKey,
      'slotTypeId': slotTypeId,
      'valueElicitationSettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              V2modelsSlotSubSlotSettingSlotSpecificationValueElicitationSetting
            >,
            List<Map<String, dynamic>>
          >(
            valueElicitationSettings,
            (value) =>
                pulumi.Input.encodeList<
                  V2modelsSlotSubSlotSettingSlotSpecificationValueElicitationSetting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mapBlockKey: pulumi.decodeInput(map['mapBlockKey'], pulumi.decodeString),
      slotTypeId: pulumi.decodeInput(map['slotTypeId'], pulumi.decodeString),
      valueElicitationSettings: pulumi.decodeOptionalInput(
        map['valueElicitationSettings'],
        (value) => pulumi.decodeObjectList(
          value,
          V2modelsSlotSubSlotSettingSlotSpecificationValueElicitationSetting
              .fromMap,
        ),
      ),
    );
  }
}
