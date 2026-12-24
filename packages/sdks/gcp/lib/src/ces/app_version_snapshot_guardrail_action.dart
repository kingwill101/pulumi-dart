// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_version_snapshot_guardrail_action_generative_answer.dart';
import 'app_version_snapshot_guardrail_action_respond_immediately.dart';
import 'app_version_snapshot_guardrail_action_transfer_agent.dart';

class const AppVersionSnapshotGuardrailAction({
  /// (Output)
  /// The agent will immediately respond with a generative answer.
  /// Structure is documented below.
  final pulumi.Input<List<AppVersionSnapshotGuardrailActionGenerativeAnswer>?>?
  generativeAnswers,

  /// (Output)
  /// The agent will immediately respond with a preconfigured response.
  /// Structure is documented below.
  final pulumi.Input<
    List<AppVersionSnapshotGuardrailActionRespondImmediately>?
  >?
  respondImmediatelies,

  /// (Output)
  /// The agent will transfer the conversation to a different agent.
  /// Structure is documented below.
  final pulumi.Input<List<AppVersionSnapshotGuardrailActionTransferAgent>?>?
  transferAgents,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'generativeAnswers':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppVersionSnapshotGuardrailActionGenerativeAnswer>,
            List<Map<String, dynamic>>
          >(
            generativeAnswers,
            (value) =>
                pulumi.Input.encodeList<
                  AppVersionSnapshotGuardrailActionGenerativeAnswer,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'respondImmediatelies':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppVersionSnapshotGuardrailActionRespondImmediately>,
            List<Map<String, dynamic>>
          >(
            respondImmediatelies,
            (value) =>
                pulumi.Input.encodeList<
                  AppVersionSnapshotGuardrailActionRespondImmediately,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'transferAgents':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppVersionSnapshotGuardrailActionTransferAgent>,
            List<Map<String, dynamic>>
          >(
            transferAgents,
            (value) =>
                pulumi.Input.encodeList<
                  AppVersionSnapshotGuardrailActionTransferAgent,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      generativeAnswers: pulumi.decodeOptionalInput(
        map['generativeAnswers'],
        (value) => pulumi.decodeObjectList(
          value,
          AppVersionSnapshotGuardrailActionGenerativeAnswer.fromMap,
        ),
      ),
      respondImmediatelies: pulumi.decodeOptionalInput(
        map['respondImmediatelies'],
        (value) => pulumi.decodeObjectList(
          value,
          AppVersionSnapshotGuardrailActionRespondImmediately.fromMap,
        ),
      ),
      transferAgents: pulumi.decodeOptionalInput(
        map['transferAgents'],
        (value) => pulumi.decodeObjectList(
          value,
          AppVersionSnapshotGuardrailActionTransferAgent.fromMap,
        ),
      ),
    );
  }
}
