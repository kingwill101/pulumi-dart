// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_casb_policies_result_actions_remediation_type.dart';
import 'get_zero_trust_casb_policies_result_actions_webhook_config.dart';

class const GetZeroTrustCasbPoliciesResultActions({
  /// List of remediation types that will be executed.
  required final pulumi.Input<
    List<GetZeroTrustCasbPoliciesResultActionsRemediationType>
  >
  remediationTypes,

  /// List of webhook configurations that will be triggered.
  required final pulumi.Input<
    List<GetZeroTrustCasbPoliciesResultActionsWebhookConfig>
  >
  webhookConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'remediationTypes':
          pulumi.Input.mapInputValue<
            List<GetZeroTrustCasbPoliciesResultActionsRemediationType>,
            List<Map<String, dynamic>>
          >(
            remediationTypes,
            (value) =>
                pulumi.Input.encodeList<
                  GetZeroTrustCasbPoliciesResultActionsRemediationType,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'webhookConfigs':
          pulumi.Input.mapInputValue<
            List<GetZeroTrustCasbPoliciesResultActionsWebhookConfig>,
            List<Map<String, dynamic>>
          >(
            webhookConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetZeroTrustCasbPoliciesResultActionsWebhookConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      remediationTypes: pulumi.decodeInput(
        map['remediationTypes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustCasbPoliciesResultActionsRemediationType.fromMap,
        ),
      ),
      webhookConfigs: pulumi.decodeInput(
        map['webhookConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustCasbPoliciesResultActionsWebhookConfig.fromMap,
        ),
      ),
    );
  }
}
