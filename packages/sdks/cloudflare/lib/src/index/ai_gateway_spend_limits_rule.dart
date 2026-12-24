// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_gateway_spend_limits_rule_ai_gateway_provider.dart';
import 'ai_gateway_spend_limits_rule_metadata.dart';
import 'ai_gateway_spend_limits_rule_model.dart';

class const AiGatewaySpendLimitsRule({
  final pulumi.Input<AiGatewaySpendLimitsRuleAiGatewayProvider?>?
  aiGatewayProvider,
  final pulumi.Input<bool?>? enabled,
  final pulumi.Input<String?>? id,
  required final pulumi.Input<double> limit,

  /// Available values: "cost".
  required final pulumi.Input<String> limitType,
  final pulumi.Input<Map<String, AiGatewaySpendLimitsRuleMetadata>?>? metadata,
  final pulumi.Input<AiGatewaySpendLimitsRuleModel?>? model,

  /// Available values: "fixed", "sliding".
  final pulumi.Input<String?>? technique,
  required final pulumi.Input<int> window,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aiGatewayProvider':
          ?pulumi.Input.mapOptionalInputValue<
            AiGatewaySpendLimitsRuleAiGatewayProvider,
            Map<String, dynamic>
          >(aiGatewayProvider, (value) => value.toMap()),
      'enabled': ?enabled,
      'id': ?id,
      'limit': limit,
      'limitType': limitType,
      'metadata':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, AiGatewaySpendLimitsRuleMetadata>,
            Map<String, Map<String, dynamic>>
          >(
            metadata,
            (value) =>
                pulumi.Input.encodeMapValues<
                  AiGatewaySpendLimitsRuleMetadata,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'model':
          ?pulumi.Input.mapOptionalInputValue<
            AiGatewaySpendLimitsRuleModel,
            Map<String, dynamic>
          >(model, (value) => value.toMap()),
      'technique': ?technique,
      'window': window,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aiGatewayProvider: pulumi.decodeOptionalObjectInput(
        map['aiGatewayProvider'],
        AiGatewaySpendLimitsRuleAiGatewayProvider.fromMap,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      limit: pulumi.decodeInput(map['limit'], pulumi.decodeNumber),
      limitType: pulumi.decodeInput(map['limitType'], pulumi.decodeString),
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        (value) => pulumi.decodeObjectMap(
          value,
          AiGatewaySpendLimitsRuleMetadata.fromMap,
        ),
      ),
      model: pulumi.decodeOptionalObjectInput(
        map['model'],
        AiGatewaySpendLimitsRuleModel.fromMap,
      ),
      technique: pulumi.decodeOptionalInput(
        map['technique'],
        pulumi.decodeString,
      ),
      window: pulumi.decodeInput(map['window'], pulumi.decodeInt),
    );
  }
}
