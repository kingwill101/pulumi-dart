// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_casb_policy_actions_remediation_type.dart';
import 'get_zero_trust_casb_policy_actions_webhook_config.dart';

class const GetZeroTrustCasbPolicyActions({
  /// List of remediation types that will be executed.
  required final pulumi.Input<
    List<GetZeroTrustCasbPolicyActionsRemediationType>
  >
  remediationTypes,

  /// List of webhook configurations that will be triggered.
  required final pulumi.Input<List<GetZeroTrustCasbPolicyActionsWebhookConfig>>
  webhookConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'remediationTypes':
          pulumi.Input.mapInputValue<
            List<GetZeroTrustCasbPolicyActionsRemediationType>,
            List<Map<String, dynamic>>
          >(
            remediationTypes,
            (value) =>
                pulumi.Input.encodeList<
                  GetZeroTrustCasbPolicyActionsRemediationType,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'webhookConfigs':
          pulumi.Input.mapInputValue<
            List<GetZeroTrustCasbPolicyActionsWebhookConfig>,
            List<Map<String, dynamic>>
          >(
            webhookConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetZeroTrustCasbPolicyActionsWebhookConfig,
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
          GetZeroTrustCasbPolicyActionsRemediationType.fromMap,
        ),
      ),
      webhookConfigs: pulumi.decodeInput(
        map['webhookConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustCasbPolicyActionsWebhookConfig.fromMap,
        ),
      ),
    );
  }
}
