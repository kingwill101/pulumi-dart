// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CxPageKnowledgeConnectorSettingsTriggerFulfillmentAdvancedSettingsLoggingSettings({
  /// Enables consent-based end-user input redaction, if true, a pre-defined session parameter **$session.params.conversation-redaction** will be used to determine if the utterance should be redacted.
  final pulumi.Input<bool?>? enableConsentBasedRedaction,

  /// Enables DF Interaction logging.
  final pulumi.Input<bool?>? enableInteractionLogging,

  /// Enables Google Cloud Logging.
  final pulumi.Input<bool?>? enableStackdriverLogging,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableConsentBasedRedaction': ?enableConsentBasedRedaction,
      'enableInteractionLogging': ?enableInteractionLogging,
      'enableStackdriverLogging': ?enableStackdriverLogging,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableConsentBasedRedaction: pulumi.decodeOptionalInput(
        map['enableConsentBasedRedaction'],
        pulumi.decodeBool,
      ),
      enableInteractionLogging: pulumi.decodeOptionalInput(
        map['enableInteractionLogging'],
        pulumi.decodeBool,
      ),
      enableStackdriverLogging: pulumi.decodeOptionalInput(
        map['enableStackdriverLogging'],
        pulumi.decodeBool,
      ),
    );
  }
}
