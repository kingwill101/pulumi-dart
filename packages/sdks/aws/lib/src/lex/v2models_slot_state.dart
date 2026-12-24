// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'v2models_slot_multiple_values_setting.dart';
import 'v2models_slot_obfuscation_setting.dart';
import 'v2models_slot_sub_slot_setting.dart';
import 'v2models_slot_timeouts.dart';
import 'v2models_slot_value_elicitation_setting.dart';

/// Input properties used for looking up and filtering V2modelsSlot resources.
class const V2modelsSlotState({
  /// Identifier of the bot associated with the slot.
  final pulumi.Input<String?>? botId,

  /// Version of the bot associated with the slot.
  final pulumi.Input<String?>? botVersion,

  /// Description of the slot.
  final pulumi.Input<String?>? description,

  /// Identifier of the intent that contains the slot.
  final pulumi.Input<String?>? intentId,

  /// Identifier of the language and locale that the slot will be used in.
  final pulumi.Input<String?>? localeId,

  /// Whether the slot returns multiple values in one response.
  /// See the `multipleValuesSetting` argument reference below.
  final pulumi.Input<List<V2modelsSlotMultipleValuesSetting>?>?
  multipleValuesSettings,

  /// Name of the slot.
  final pulumi.Input<String?>? name,

  /// Determines how slot values are used in Amazon CloudWatch logs.
  /// See the `obfuscationSetting` argument reference below.
  final pulumi.Input<List<V2modelsSlotObfuscationSetting>?>?
  obfuscationSettings,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Unique identifier associated with the slot.
  final pulumi.Input<String?>? slotId,

  /// Unique identifier for the slot type associated with this slot.
  final pulumi.Input<String?>? slotTypeId,

  /// Specifications for the constituent sub slots and the expression for the composite slot.
  /// See the `subSlotSetting` argument reference below.
  final pulumi.Input<List<V2modelsSlotSubSlotSetting>?>? subSlotSettings,
  final pulumi.Input<V2modelsSlotTimeouts?>? timeouts,

  /// Prompts that Amazon Lex sends to the user to elicit a response that provides the value for the slot.
  /// If you configure this block without `prompt_specification.*.prompt_attempts_specification`, AWS will provide default `promptAttemptsSpecification` blocks for the initial prompt (map key `Initial`) and each retry attempt (map keys `Retry1`, `Retry2`, etc.).
  /// This will cause Terraform to report differences.
  /// Use the `valueElicitationSetting` configuration above in the `valueElicitationSetting` example to avoid differences resulting from AWS default configurations.
  /// See the `valueElicitationSetting` argument reference below.
  ///
  /// The following arguments are optional:
  final pulumi.Input<V2modelsSlotValueElicitationSetting?>?
  valueElicitationSetting,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'botId': ?botId,
      'botVersion': ?botVersion,
      'description': ?description,
      'intentId': ?intentId,
      'localeId': ?localeId,
      'multipleValuesSettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<V2modelsSlotMultipleValuesSetting>,
            List<Map<String, dynamic>>
          >(
            multipleValuesSettings,
            (value) =>
                pulumi.Input.encodeList<
                  V2modelsSlotMultipleValuesSetting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'obfuscationSettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<V2modelsSlotObfuscationSetting>,
            List<Map<String, dynamic>>
          >(
            obfuscationSettings,
            (value) =>
                pulumi.Input.encodeList<
                  V2modelsSlotObfuscationSetting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'region': ?region,
      'slotId': ?slotId,
      'slotTypeId': ?slotTypeId,
      'subSlotSettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<V2modelsSlotSubSlotSetting>,
            List<Map<String, dynamic>>
          >(
            subSlotSettings,
            (value) =>
                pulumi.Input.encodeList<
                  V2modelsSlotSubSlotSetting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsSlotTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'valueElicitationSetting':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsSlotValueElicitationSetting,
            Map<String, dynamic>
          >(valueElicitationSetting, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      botId: pulumi.decodeOptionalInput(map['botId'], pulumi.decodeString),
      botVersion: pulumi.decodeOptionalInput(
        map['botVersion'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      intentId: pulumi.decodeOptionalInput(
        map['intentId'],
        pulumi.decodeString,
      ),
      localeId: pulumi.decodeOptionalInput(
        map['localeId'],
        pulumi.decodeString,
      ),
      multipleValuesSettings: pulumi.decodeOptionalInput(
        map['multipleValuesSettings'],
        (value) => pulumi.decodeObjectList(
          value,
          V2modelsSlotMultipleValuesSetting.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      obfuscationSettings: pulumi.decodeOptionalInput(
        map['obfuscationSettings'],
        (value) => pulumi.decodeObjectList(
          value,
          V2modelsSlotObfuscationSetting.fromMap,
        ),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      slotId: pulumi.decodeOptionalInput(map['slotId'], pulumi.decodeString),
      slotTypeId: pulumi.decodeOptionalInput(
        map['slotTypeId'],
        pulumi.decodeString,
      ),
      subSlotSettings: pulumi.decodeOptionalInput(
        map['subSlotSettings'],
        (value) =>
            pulumi.decodeObjectList(value, V2modelsSlotSubSlotSetting.fromMap),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        V2modelsSlotTimeouts.fromMap,
      ),
      valueElicitationSetting: pulumi.decodeOptionalObjectInput(
        map['valueElicitationSetting'],
        V2modelsSlotValueElicitationSetting.fromMap,
      ),
    );
  }
}
