// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'runbook_association_property.dart';

/// {@template pulumi_automation_webhook_args_doc}
/// The set of arguments for Webhook.
/// {@endtemplate}
/// {@macro pulumi_automation_webhook_args_doc}
class const WebhookArgs({
  /// The name of the automation account.
  required final pulumi.Input<String> automationAccountName,

  /// Gets or sets the expiry time.
  final pulumi.Input<String?>? expiryTime,

  /// Gets or sets the value of the enabled flag of webhook.
  final pulumi.Input<bool?>? isEnabled,

  /// Gets or sets the name of the webhook.
  required final pulumi.Input<String> name,

  /// Gets or sets the parameters of the job.
  final pulumi.Input<Map<String, String>?>? parameters,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Gets or sets the name of the hybrid worker group the webhook job will run on.
  final pulumi.Input<String?>? runOn,

  /// Gets or sets the runbook.
  final pulumi.Input<RunbookAssociationProperty?>? runbook,

  /// Gets or sets the uri.
  final pulumi.Input<String?>? uri,

  /// The webhook name.
  final pulumi.Input<String?>? webhookName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automationAccountName': automationAccountName,
      'expiryTime': ?expiryTime,
      'isEnabled': ?isEnabled,
      'name': name,
      'parameters': ?parameters,
      'resourceGroupName': resourceGroupName,
      'runOn': ?runOn,
      'runbook':
          ?pulumi.Input.mapOptionalInputValue<
            RunbookAssociationProperty,
            Map<String, dynamic>
          >(runbook, (value) => value.toMap()),
      'uri': ?uri,
      'webhookName': ?webhookName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automationAccountName: pulumi.decodeInput(
        map['automationAccountName'],
        pulumi.decodeString,
      ),
      expiryTime: pulumi.decodeOptionalInput(
        map['expiryTime'],
        pulumi.decodeString,
      ),
      isEnabled: pulumi.decodeOptionalInput(
        map['isEnabled'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      runOn: pulumi.decodeOptionalInput(map['runOn'], pulumi.decodeString),
      runbook: pulumi.decodeOptionalObjectInput(
        map['runbook'],
        RunbookAssociationProperty.fromMap,
      ),
      uri: pulumi.decodeOptionalInput(map['uri'], pulumi.decodeString),
      webhookName: pulumi.decodeOptionalInput(
        map['webhookName'],
        pulumi.decodeString,
      ),
    );
  }
}
