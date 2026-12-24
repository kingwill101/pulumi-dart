// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Settings of suggestion trigger.
class const GoogleCloudDialogflowV2beta1HumanAgentAssistantConfigSuggestionTriggerSettings({
  /// Do not trigger if last utterance is small talk.
  final pulumi.Input<bool?>? noSmallTalk,

  /// Only trigger suggestion if participant role of last utterance is END_USER.
  final pulumi.Input<bool?>? onlyEndUser,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'noSmallTalk': ?noSmallTalk,
      'onlyEndUser': ?onlyEndUser,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      noSmallTalk: pulumi.decodeOptionalInput(
        map['noSmallTalk'],
        pulumi.decodeBool,
      ),
      onlyEndUser: pulumi.decodeOptionalInput(
        map['onlyEndUser'],
        pulumi.decodeBool,
      ),
    );
  }
}
