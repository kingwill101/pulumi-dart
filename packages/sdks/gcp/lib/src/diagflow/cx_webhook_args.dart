// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cx_webhook_generic_web_service.dart';
import 'cx_webhook_service_directory.dart';

/// {@template pulumi_diagflow_cx_webhook_cx_webhook_args_doc}
/// The set of arguments for CxWebhook.
/// {@endtemplate}
/// {@macro pulumi_diagflow_cx_webhook_cx_webhook_args_doc}
class const CxWebhookArgs({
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
  required final pulumi.Input<String> displayName,

  /// Deprecated. Indicates if automatic spell correction is enabled in detect intent requests.
  final pulumi.Input<bool?>? enableSpellCorrection,

  /// Deprecated. Determines whether this agent should log conversation queries.
  final pulumi.Input<bool?>? enableStackdriverLogging,

  /// Represents configuration for a generic web service.
  /// Structure is documented below.
  final pulumi.Input<CxWebhookGenericWebService?>? genericWebService,

  /// The agent to create a webhook for.
  /// Format: projects/&lt;Project ID&gt;/locations/&lt;Location ID&gt;/agents/&lt;Agent ID&gt;.
  final pulumi.Input<String?>? parent,

  /// Deprecated. Name of the SecuritySettings reference for the agent. Format: projects/&lt;Project ID&gt;/locations/&lt;Location ID&gt;/securitySettings/&lt;Security Settings ID&gt;.
  final pulumi.Input<String?>? securitySettings,

  /// Configuration for a Service Directory service.
  /// Structure is documented below.
  final pulumi.Input<CxWebhookServiceDirectory?>? serviceDirectory,

  /// Webhook execution timeout.
  final pulumi.Input<String?>? timeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'disabled': ?disabled,
      'displayName': displayName,
      'enableSpellCorrection': ?enableSpellCorrection,
      'enableStackdriverLogging': ?enableStackdriverLogging,
      'genericWebService':
          ?pulumi.Input.mapOptionalInputValue<
            CxWebhookGenericWebService,
            Map<String, dynamic>
          >(genericWebService, (value) => value.toMap()),
      'parent': ?parent,
      'securitySettings': ?securitySettings,
      'serviceDirectory':
          ?pulumi.Input.mapOptionalInputValue<
            CxWebhookServiceDirectory,
            Map<String, dynamic>
          >(serviceDirectory, (value) => value.toMap()),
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
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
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
      parent: pulumi.decodeOptionalInput(map['parent'], pulumi.decodeString),
      securitySettings: pulumi.decodeOptionalInput(
        map['securitySettings'],
        pulumi.decodeString,
      ),
      serviceDirectory: pulumi.decodeOptionalObjectInput(
        map['serviceDirectory'],
        CxWebhookServiceDirectory.fromMap,
      ),
      timeout: pulumi.decodeOptionalInput(map['timeout'], pulumi.decodeString),
    );
  }
}
