// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Settings of suggestion trigger.
class const GoogleCloudDialogflowV2HumanAgentAssistantConfigSuggestionTriggerSettingsResponse({
  /// Do not trigger if last utterance is small talk.
  required final pulumi.Input<bool> noSmalltalk,

  /// Only trigger suggestion if participant role of last utterance is END_USER.
  required final pulumi.Input<bool> onlyEndUser,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'noSmalltalk': noSmalltalk,
      'onlyEndUser': onlyEndUser,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      noSmalltalk: pulumi.decodeInput(map['noSmalltalk'], pulumi.decodeBool),
      onlyEndUser: pulumi.decodeInput(map['onlyEndUser'], pulumi.decodeBool),
    );
  }
}
