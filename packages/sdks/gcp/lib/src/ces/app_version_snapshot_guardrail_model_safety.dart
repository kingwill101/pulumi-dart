// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_version_snapshot_guardrail_model_safety_safety_setting.dart';

class const AppVersionSnapshotGuardrailModelSafety({
  /// (Output)
  /// List of safety settings.
  /// Structure is documented below.
  final pulumi.Input<
    List<AppVersionSnapshotGuardrailModelSafetySafetySetting>?
  >?
  safetySettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'safetySettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppVersionSnapshotGuardrailModelSafetySafetySetting>,
            List<Map<String, dynamic>>
          >(
            safetySettings,
            (value) =>
                pulumi.Input.encodeList<
                  AppVersionSnapshotGuardrailModelSafetySafetySetting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      safetySettings: pulumi.decodeOptionalInput(
        map['safetySettings'],
        (value) => pulumi.decodeObjectList(
          value,
          AppVersionSnapshotGuardrailModelSafetySafetySetting.fromMap,
        ),
      ),
    );
  }
}
