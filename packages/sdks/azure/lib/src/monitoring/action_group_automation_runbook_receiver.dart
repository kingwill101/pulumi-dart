// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ActionGroupAutomationRunbookReceiver({
  /// The automation account ID which holds this runbook and authenticates to Azure resources.
  required final pulumi.Input<String> automationAccountId,

  /// Indicates whether this instance is global runbook.
  required final pulumi.Input<bool> isGlobalRunbook,

  /// The name of the automation runbook receiver.
  required final pulumi.Input<String> name,

  /// The name for this runbook.
  required final pulumi.Input<String> runbookName,

  /// The URI where webhooks should be sent.
  required final pulumi.Input<String> serviceUri,

  /// Enables or disables the common alert schema.
  final pulumi.Input<bool?>? useCommonAlertSchema,

  /// The resource id for webhook linked to this runbook.
  required final pulumi.Input<String> webhookResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automationAccountId': automationAccountId,
      'isGlobalRunbook': isGlobalRunbook,
      'name': name,
      'runbookName': runbookName,
      'serviceUri': serviceUri,
      'useCommonAlertSchema': ?useCommonAlertSchema,
      'webhookResourceId': webhookResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automationAccountId: pulumi.decodeInput(
        map['automationAccountId'],
        pulumi.decodeString,
      ),
      isGlobalRunbook: pulumi.decodeInput(
        map['isGlobalRunbook'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      runbookName: pulumi.decodeInput(map['runbookName'], pulumi.decodeString),
      serviceUri: pulumi.decodeInput(map['serviceUri'], pulumi.decodeString),
      useCommonAlertSchema: pulumi.decodeOptionalInput(
        map['useCommonAlertSchema'],
        pulumi.decodeBool,
      ),
      webhookResourceId: pulumi.decodeInput(
        map['webhookResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
