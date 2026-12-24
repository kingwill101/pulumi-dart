// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'v2models_slot_sub_slot_setting_slot_specification.dart';

class const V2modelsSlotSubSlotSetting({
  /// Expression text for defining the constituent sub slots in the composite slot using logical `AND` and `OR` operators.
  final pulumi.Input<String?>? expression,

  /// Specifications for the constituent sub slots of a composite slot.
  /// See the `slotSpecification` argument reference below.
  final pulumi.Input<List<V2modelsSlotSubSlotSettingSlotSpecification>?>?
  slotSpecifications,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expression': ?expression,
      'slotSpecifications':
          ?pulumi.Input.mapOptionalInputValue<
            List<V2modelsSlotSubSlotSettingSlotSpecification>,
            List<Map<String, dynamic>>
          >(
            slotSpecifications,
            (value) =>
                pulumi.Input.encodeList<
                  V2modelsSlotSubSlotSettingSlotSpecification,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expression: pulumi.decodeOptionalInput(
        map['expression'],
        pulumi.decodeString,
      ),
      slotSpecifications: pulumi.decodeOptionalInput(
        map['slotSpecifications'],
        (value) => pulumi.decodeObjectList(
          value,
          V2modelsSlotSubSlotSettingSlotSpecification.fromMap,
        ),
      ),
    );
  }
}
