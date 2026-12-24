// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_ai_gateway_spend_limits_rule_ai_gateway_provider.dart';
import 'get_ai_gateway_spend_limits_rule_metadata.dart';
import 'get_ai_gateway_spend_limits_rule_model.dart';

class const GetAiGatewaySpendLimitsRule({
  required final pulumi.Input<GetAiGatewaySpendLimitsRuleAiGatewayProvider>
  aiGatewayProvider,
  required final pulumi.Input<bool> enabled,
  required final pulumi.Input<String> id,
  required final pulumi.Input<double> limit,

  /// Available values: "cost".
  required final pulumi.Input<String> limitType,
  required final pulumi.Input<Map<String, GetAiGatewaySpendLimitsRuleMetadata>>
  metadata,
  required final pulumi.Input<GetAiGatewaySpendLimitsRuleModel> model,

  /// Available values: "fixed", "sliding".
  required final pulumi.Input<String> technique,
  required final pulumi.Input<int> window,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aiGatewayProvider':
          pulumi.Input.mapInputValue<
            GetAiGatewaySpendLimitsRuleAiGatewayProvider,
            Map<String, dynamic>
          >(aiGatewayProvider, (value) => value.toMap()),
      'enabled': enabled,
      'id': id,
      'limit': limit,
      'limitType': limitType,
      'metadata':
          pulumi.Input.mapInputValue<
            Map<String, GetAiGatewaySpendLimitsRuleMetadata>,
            Map<String, Map<String, dynamic>>
          >(
            metadata,
            (value) =>
                pulumi.Input.encodeMapValues<
                  GetAiGatewaySpendLimitsRuleMetadata,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'model':
          pulumi.Input.mapInputValue<
            GetAiGatewaySpendLimitsRuleModel,
            Map<String, dynamic>
          >(model, (value) => value.toMap()),
      'technique': technique,
      'window': window,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aiGatewayProvider: pulumi.decodeObjectInput(
        map['aiGatewayProvider'],
        GetAiGatewaySpendLimitsRuleAiGatewayProvider.fromMap,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      limit: pulumi.decodeInput(map['limit'], pulumi.decodeNumber),
      limitType: pulumi.decodeInput(map['limitType'], pulumi.decodeString),
      metadata: pulumi.decodeInput(
        map['metadata'],
        (value) => pulumi.decodeObjectMap(
          value,
          GetAiGatewaySpendLimitsRuleMetadata.fromMap,
        ),
      ),
      model: pulumi.decodeObjectInput(
        map['model'],
        GetAiGatewaySpendLimitsRuleModel.fromMap,
      ),
      technique: pulumi.decodeInput(map['technique'], pulumi.decodeString),
      window: pulumi.decodeInput(map['window'], pulumi.decodeInt),
    );
  }
}
