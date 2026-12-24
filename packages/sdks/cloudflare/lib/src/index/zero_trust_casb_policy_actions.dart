// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_casb_policy_actions_remediation_type.dart';
import 'zero_trust_casb_policy_actions_webhook_config.dart';

class const ZeroTrustCasbPolicyActions({
  /// Remediation actions to execute (at most one).
  final pulumi.Input<List<ZeroTrustCasbPolicyActionsRemediationType>?>?
  remediationTypes,

  /// Webhook actions to execute.
  final pulumi.Input<List<ZeroTrustCasbPolicyActionsWebhookConfig>?>?
  webhookConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'remediationTypes':
          ?pulumi.Input.mapOptionalInputValue<
            List<ZeroTrustCasbPolicyActionsRemediationType>,
            List<Map<String, dynamic>>
          >(
            remediationTypes,
            (value) =>
                pulumi.Input.encodeList<
                  ZeroTrustCasbPolicyActionsRemediationType,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'webhookConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<ZeroTrustCasbPolicyActionsWebhookConfig>,
            List<Map<String, dynamic>>
          >(
            webhookConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  ZeroTrustCasbPolicyActionsWebhookConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      remediationTypes: pulumi.decodeOptionalInput(
        map['remediationTypes'],
        (value) => pulumi.decodeObjectList(
          value,
          ZeroTrustCasbPolicyActionsRemediationType.fromMap,
        ),
      ),
      webhookConfigs: pulumi.decodeOptionalInput(
        map['webhookConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          ZeroTrustCasbPolicyActionsWebhookConfig.fromMap,
        ),
      ),
    );
  }
}
