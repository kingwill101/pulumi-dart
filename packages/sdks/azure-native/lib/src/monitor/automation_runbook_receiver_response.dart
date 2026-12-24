// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The Azure Automation Runbook notification receiver.
class AutomationRunbookReceiverResponse {
  /// The Azure automation account Id which holds this runbook and authenticate to Azure resource.
  final pulumi.Input<String> automationAccountId;

  /// Indicates whether this instance is global runbook.
  final pulumi.Input<bool> isGlobalRunbook;

  /// The principal id of the managed identity. The value can be "None", "SystemAssigned"
  final pulumi.Input<String?>? managedIdentity;

  /// Indicates name of the webhook.
  final pulumi.Input<String?>? name;

  /// The name for this runbook.
  final pulumi.Input<String> runbookName;

  /// The URI where webhooks should be sent.
  final pulumi.Input<String?>? serviceUri;

  /// Indicates whether to use common alert schema.
  final pulumi.Input<bool?>? useCommonAlertSchema;

  /// The resource id for webhook linked to this runbook.
  final pulumi.Input<String> webhookResourceId;

  /// Creates a new [AutomationRunbookReceiverResponse].
  /// [automationAccountId] The Azure automation account Id which holds this runbook and authenticate to Azure resource.
  /// [isGlobalRunbook] Indicates whether this instance is global runbook.
  /// [managedIdentity] The principal id of the managed identity. The value can be "None", "SystemAssigned"
  /// [name] Indicates name of the webhook.
  /// [runbookName] The name for this runbook.
  /// [serviceUri] The URI where webhooks should be sent.
  /// [useCommonAlertSchema] Indicates whether to use common alert schema.
  /// [webhookResourceId] The resource id for webhook linked to this runbook.
  new({
    required this.automationAccountId,
    required this.isGlobalRunbook,
    this.managedIdentity,
    this.name,
    required this.runbookName,
    this.serviceUri,
    pulumi.Input<bool?>? useCommonAlertSchema,
    required this.webhookResourceId,
  }) : useCommonAlertSchema =
           useCommonAlertSchema ?? pulumi.Input.fromValue(false);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automationAccountId': automationAccountId,
      'isGlobalRunbook': isGlobalRunbook,
      'managedIdentity': ?managedIdentity,
      'name': ?name,
      'runbookName': runbookName,
      'serviceUri': ?serviceUri,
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
      managedIdentity: pulumi.decodeOptionalInput(
        map['managedIdentity'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      runbookName: pulumi.decodeInput(map['runbookName'], pulumi.decodeString),
      serviceUri: pulumi.decodeOptionalInput(
        map['serviceUri'],
        pulumi.decodeString,
      ),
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
