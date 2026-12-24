// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_automation_webhook_webhook_args_doc}
/// The set of arguments for Webhook.
/// {@endtemplate}
/// {@macro pulumi_automation_webhook_webhook_args_doc}
class const WebhookArgs({
  /// The name of the automation account in which the Webhook is created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> automationAccountName,

  /// Controls if Webhook is enabled. Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// Timestamp when the webhook expires. Changing this forces a new resource to be created.
  required final pulumi.Input<String> expiryTime,

  /// Specifies the name of the Webhook. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Map of input parameters passed to runbook.
  final pulumi.Input<Map<String, String>?>? parameters,

  /// The name of the resource group in which the Webhook is created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the hybrid worker group the Webhook job will run on.
  final pulumi.Input<String?>? runOnWorkerGroup,

  /// Name of the Automation Runbook to execute by Webhook.
  required final pulumi.Input<String> runbookName,

  /// URI to initiate the webhook. Can be generated using [Generate URI API](https://docs.microsoft.com/rest/api/automation/webhook/generate-uri). By default, new URI is generated on each new resource creation. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automationAccountName': automationAccountName,
      'enabled': ?enabled,
      'expiryTime': expiryTime,
      'name': ?name,
      'parameters': ?parameters,
      'resourceGroupName': resourceGroupName,
      'runOnWorkerGroup': ?runOnWorkerGroup,
      'runbookName': runbookName,
      'uri': ?uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automationAccountName: pulumi.decodeInput(
        map['automationAccountName'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      expiryTime: pulumi.decodeInput(map['expiryTime'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      runOnWorkerGroup: pulumi.decodeOptionalInput(
        map['runOnWorkerGroup'],
        pulumi.decodeString,
      ),
      runbookName: pulumi.decodeInput(map['runbookName'], pulumi.decodeString),
      uri: pulumi.decodeOptionalInput(map['uri'], pulumi.decodeString),
    );
  }
}
