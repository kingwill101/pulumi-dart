// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_semantic_governance_policy_engine_gateway_config.dart';

/// Input properties used for looking up and filtering AiSemanticGovernancePolicyEngine resources.
class const AiSemanticGovernancePolicyEngineState({
  /// The time the SemanticGovernancePolicyEngine was created, in RFC3339
  /// UTC "Zulu" format.
  final pulumi.Input<String?>? createTime,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Configurations for gateways, keyed by a user-defined gateway name. At most
  /// 5 gateway configurations are allowed. Each gateway name must be 1-63
  /// characters, start with a lowercase letter, contain only lowercase letters,
  /// numbers and hyphens, and not end with a hyphen.
  /// Structure is documented below.
  final pulumi.Input<List<AiSemanticGovernancePolicyEngineGatewayConfig>?>?
  gatewayConfigs,

  /// The IP address allocated for the SGPE's managed PSC endpoint.
  final pulumi.Input<String?>? ipAddress,

  /// The resource name of the SemanticGovernancePolicyEngine, in the form
  /// 'projects/{project}/locations/{region}/semanticGovernancePolicyEngine'.
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The Private Service Connect forwarding rule URI for the SGPE's
  /// managed endpoint.
  final pulumi.Input<String?>? pscForwardingRule,

  /// The Private Service Connect service attachment URI for the SGPE's
  /// managed endpoint.
  final pulumi.Input<String?>? pscServiceAttachment,

  /// The region of the SemanticGovernancePolicyEngine, e.g. 'us-central1'.
  final pulumi.Input<String?>? region,

  /// The current state of the SemanticGovernancePolicyEngine. One of:
  /// STATE_UNSPECIFIED, PROVISIONING, ACTIVE, FAILED, DEPROVISIONING,
  /// INACTIVE. `FAILED` indicates provisioning did not succeed; recover by
  /// destroying the resource (deprovision) or re-applying (re-provision).
  final pulumi.Input<String?>? state,

  /// The time the SemanticGovernancePolicyEngine was last updated, in
  /// RFC3339 UTC "Zulu" format.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'gatewayConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<AiSemanticGovernancePolicyEngineGatewayConfig>,
            List<Map<String, dynamic>>
          >(
            gatewayConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  AiSemanticGovernancePolicyEngineGatewayConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ipAddress': ?ipAddress,
      'name': ?name,
      'project': ?project,
      'pscForwardingRule': ?pscForwardingRule,
      'pscServiceAttachment': ?pscServiceAttachment,
      'region': ?region,
      'state': ?state,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      gatewayConfigs: pulumi.decodeOptionalInput(
        map['gatewayConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          AiSemanticGovernancePolicyEngineGatewayConfig.fromMap,
        ),
      ),
      ipAddress: pulumi.decodeOptionalInput(
        map['ipAddress'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      pscForwardingRule: pulumi.decodeOptionalInput(
        map['pscForwardingRule'],
        pulumi.decodeString,
      ),
      pscServiceAttachment: pulumi.decodeOptionalInput(
        map['pscServiceAttachment'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
