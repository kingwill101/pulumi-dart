// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_version_snapshot_guardrail_action_respond_immediately_response.dart';

class const AppVersionSnapshotGuardrailActionRespondImmediately({
  /// (Output)
  /// The canned responses for the agent to choose from. The response is chosen
  /// randomly.
  /// Structure is documented below.
  final pulumi.Input<
    List<AppVersionSnapshotGuardrailActionRespondImmediatelyResponse>?
  >?
  responses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'responses':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppVersionSnapshotGuardrailActionRespondImmediatelyResponse>,
            List<Map<String, dynamic>>
          >(
            responses,
            (value) =>
                pulumi.Input.encodeList<
                  AppVersionSnapshotGuardrailActionRespondImmediatelyResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      responses: pulumi.decodeOptionalInput(
        map['responses'],
        (value) => pulumi.decodeObjectList(
          value,
          AppVersionSnapshotGuardrailActionRespondImmediatelyResponse.fromMap,
        ),
      ),
    );
  }
}
