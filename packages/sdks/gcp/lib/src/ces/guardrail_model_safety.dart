// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'guardrail_model_safety_safety_setting.dart';

class const GuardrailModelSafety({
  /// List of safety settings.
  /// Structure is documented below.
  required final pulumi.Input<List<GuardrailModelSafetySafetySetting>>
  safetySettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'safetySettings':
          pulumi.Input.mapInputValue<
            List<GuardrailModelSafetySafetySetting>,
            List<Map<String, dynamic>>
          >(
            safetySettings,
            (value) =>
                pulumi.Input.encodeList<
                  GuardrailModelSafetySafetySetting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      safetySettings: pulumi.decodeInput(
        map['safetySettings'],
        (value) => pulumi.decodeObjectList(
          value,
          GuardrailModelSafetySafetySetting.fromMap,
        ),
      ),
    );
  }
}
