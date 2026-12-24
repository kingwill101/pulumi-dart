// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cx_webhook_generic_web_service.dart';
import 'cx_webhook_service_directory.dart';

/// Input properties used for looking up and filtering CxWebhook resources.
class const CxWebhookState({
  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Indicates whether the webhook is disabled.
  final pulumi.Input<bool?>? disabled,

  /// The human-readable name of the webhook, unique within the agent.
  final pulumi.Input<String?>? displayName,

  /// Deprecated. Indicates if automatic spell correction is enabled in detect intent requests.
  final pulumi.Input<bool?>? enableSpellCorrection,

  /// Deprecated. Determines whether this agent should log conversation queries.
  final pulumi.Input<bool?>? enableStackdriverLogging,

  /// Represents configuration for a generic web service.
  /// Structure is documented below.
  final pulumi.Input<CxWebhookGenericWebService?>? genericWebService,

  /// The unique identifier of the webhook.
  /// Format: projects/&lt;Project ID&gt;/locations/&lt;Location ID&gt;/agents/&lt;Agent ID&gt;/webhooks/&lt;Webhook ID&gt;.
  final pulumi.Input<String?>? name,

  /// The agent to create a webhook for.
  /// Format: projects/&lt;Project ID&gt;/locations/&lt;Location ID&gt;/agents/&lt;Agent ID&gt;.
  final pulumi.Input<String?>? parent,

  /// Deprecated. Name of the SecuritySettings reference for the agent. Format: projects/&lt;Project ID&gt;/locations/&lt;Location ID&gt;/securitySettings/&lt;Security Settings ID&gt;.
  final pulumi.Input<String?>? securitySettings,

  /// Configuration for a Service Directory service.
  /// Structure is documented below.
  final pulumi.Input<CxWebhookServiceDirectory?>? serviceDirectory,

  /// Deprecated. Name of the start flow in this agent. A start flow will be automatically created when the agent is created, and can only be deleted by deleting the agent. Format: projects/&lt;Project ID&gt;/locations/&lt;Location ID&gt;/agents/&lt;Agent ID&gt;/flows/&lt;Flow ID&gt;.
  final pulumi.Input<String?>? startFlow,

  /// Webhook execution timeout.
  final pulumi.Input<String?>? timeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'disabled': ?disabled,
      'displayName': ?displayName,
      'enableSpellCorrection': ?enableSpellCorrection,
      'enableStackdriverLogging': ?enableStackdriverLogging,
      'genericWebService':
          ?pulumi.Input.mapOptionalInputValue<
            CxWebhookGenericWebService,
            Map<String, dynamic>
          >(genericWebService, (value) => value.toMap()),
      'name': ?name,
      'parent': ?parent,
      'securitySettings': ?securitySettings,
      'serviceDirectory':
          ?pulumi.Input.mapOptionalInputValue<
            CxWebhookServiceDirectory,
            Map<String, dynamic>
          >(serviceDirectory, (value) => value.toMap()),
      'startFlow': ?startFlow,
      'timeout': ?timeout,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      disabled: pulumi.decodeOptionalInput(map['disabled'], pulumi.decodeBool),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      enableSpellCorrection: pulumi.decodeOptionalInput(
        map['enableSpellCorrection'],
        pulumi.decodeBool,
      ),
      enableStackdriverLogging: pulumi.decodeOptionalInput(
        map['enableStackdriverLogging'],
        pulumi.decodeBool,
      ),
      genericWebService: pulumi.decodeOptionalObjectInput(
        map['genericWebService'],
        CxWebhookGenericWebService.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parent: pulumi.decodeOptionalInput(map['parent'], pulumi.decodeString),
      securitySettings: pulumi.decodeOptionalInput(
        map['securitySettings'],
        pulumi.decodeString,
      ),
      serviceDirectory: pulumi.decodeOptionalObjectInput(
        map['serviceDirectory'],
        CxWebhookServiceDirectory.fromMap,
      ),
      startFlow: pulumi.decodeOptionalInput(
        map['startFlow'],
        pulumi.decodeString,
      ),
      timeout: pulumi.decodeOptionalInput(map['timeout'], pulumi.decodeString),
    );
  }
}
