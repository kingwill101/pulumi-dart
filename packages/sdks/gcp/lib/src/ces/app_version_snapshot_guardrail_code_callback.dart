// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_version_snapshot_guardrail_code_callback_after_agent_callback.dart';
import 'app_version_snapshot_guardrail_code_callback_after_model_callback.dart';
import 'app_version_snapshot_guardrail_code_callback_before_agent_callback.dart';
import 'app_version_snapshot_guardrail_code_callback_before_model_callback.dart';

class const AppVersionSnapshotGuardrailCodeCallback({
  /// (Output)
  /// A callback defines the custom logic to be executed at various stages of
  /// agent interaction.
  /// Structure is documented below.
  final pulumi.Input<
    List<AppVersionSnapshotGuardrailCodeCallbackAfterAgentCallback>?
  >?
  afterAgentCallbacks,

  /// (Output)
  /// A callback defines the custom logic to be executed at various stages of
  /// agent interaction.
  /// Structure is documented below.
  final pulumi.Input<
    List<AppVersionSnapshotGuardrailCodeCallbackAfterModelCallback>?
  >?
  afterModelCallbacks,

  /// (Output)
  /// A callback defines the custom logic to be executed at various stages of
  /// agent interaction.
  /// Structure is documented below.
  final pulumi.Input<
    List<AppVersionSnapshotGuardrailCodeCallbackBeforeAgentCallback>?
  >?
  beforeAgentCallbacks,

  /// (Output)
  /// A callback defines the custom logic to be executed at various stages of
  /// agent interaction.
  /// Structure is documented below.
  final pulumi.Input<
    List<AppVersionSnapshotGuardrailCodeCallbackBeforeModelCallback>?
  >?
  beforeModelCallbacks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'afterAgentCallbacks':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppVersionSnapshotGuardrailCodeCallbackAfterAgentCallback>,
            List<Map<String, dynamic>>
          >(
            afterAgentCallbacks,
            (value) =>
                pulumi.Input.encodeList<
                  AppVersionSnapshotGuardrailCodeCallbackAfterAgentCallback,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'afterModelCallbacks':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppVersionSnapshotGuardrailCodeCallbackAfterModelCallback>,
            List<Map<String, dynamic>>
          >(
            afterModelCallbacks,
            (value) =>
                pulumi.Input.encodeList<
                  AppVersionSnapshotGuardrailCodeCallbackAfterModelCallback,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'beforeAgentCallbacks':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppVersionSnapshotGuardrailCodeCallbackBeforeAgentCallback>,
            List<Map<String, dynamic>>
          >(
            beforeAgentCallbacks,
            (value) =>
                pulumi.Input.encodeList<
                  AppVersionSnapshotGuardrailCodeCallbackBeforeAgentCallback,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'beforeModelCallbacks':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppVersionSnapshotGuardrailCodeCallbackBeforeModelCallback>,
            List<Map<String, dynamic>>
          >(
            beforeModelCallbacks,
            (value) =>
                pulumi.Input.encodeList<
                  AppVersionSnapshotGuardrailCodeCallbackBeforeModelCallback,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      afterAgentCallbacks: pulumi.decodeOptionalInput(
        map['afterAgentCallbacks'],
        (value) => pulumi.decodeObjectList(
          value,
          AppVersionSnapshotGuardrailCodeCallbackAfterAgentCallback.fromMap,
        ),
      ),
      afterModelCallbacks: pulumi.decodeOptionalInput(
        map['afterModelCallbacks'],
        (value) => pulumi.decodeObjectList(
          value,
          AppVersionSnapshotGuardrailCodeCallbackAfterModelCallback.fromMap,
        ),
      ),
      beforeAgentCallbacks: pulumi.decodeOptionalInput(
        map['beforeAgentCallbacks'],
        (value) => pulumi.decodeObjectList(
          value,
          AppVersionSnapshotGuardrailCodeCallbackBeforeAgentCallback.fromMap,
        ),
      ),
      beforeModelCallbacks: pulumi.decodeOptionalInput(
        map['beforeModelCallbacks'],
        (value) => pulumi.decodeObjectList(
          value,
          AppVersionSnapshotGuardrailCodeCallbackBeforeModelCallback.fromMap,
        ),
      ),
    );
  }
}
