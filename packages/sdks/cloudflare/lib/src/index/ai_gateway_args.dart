// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_gateway_dlp.dart';
import 'ai_gateway_guardrails.dart';
import 'ai_gateway_otel.dart';
import 'ai_gateway_spend_limits.dart';
import 'ai_gateway_stripe.dart';

/// {@template pulumi_index_ai_gateway_ai_gateway_args_doc}
/// The set of arguments for AiGateway.
/// {@endtemplate}
/// {@macro pulumi_index_ai_gateway_ai_gateway_args_doc}
class const AiGatewayArgs({
  required final pulumi.Input<String> accountId,

  /// Unique identifier of the AI Gateway within the account.
  required final pulumi.Input<String> aiGatewayId,

  /// Require authentication for gateway access. New gateways must have authentication enabled. Once enabled, authentication cannot be disabled.
  final pulumi.Input<bool?>? authentication,

  /// Requires customer-provided provider credentials and prevents fallback to Unified Billing.
  final pulumi.Input<bool?>? byokOnly,
  required final pulumi.Input<bool> cacheInvalidateOnUpdate,
  required final pulumi.Input<int> cacheTtl,
  required final pulumi.Input<bool> collectLogs,
  final pulumi.Input<AiGatewayDlp?>? dlp,
  final pulumi.Input<AiGatewayGuardrails?>? guardrails,
  final pulumi.Input<bool?>? logClassification,
  final pulumi.Input<int?>? logManagement,

  /// Available values: "STOP*INSERTING", "DELETE*OLDEST".
  final pulumi.Input<String?>? logManagementStrategy,
  final pulumi.Input<bool?>? logpush,
  final pulumi.Input<String?>? logpushPublicKey,

  /// Lets requests to a model use every provider that serves it. When off, a model uses only the providers it launched with, so a provider added later receives none of its traffic. A request that names providers (the cf-aig-allowed-providers header or routing.allowedProviders) can still use any of them. Model aliases (custom/) are not restricted.
  final pulumi.Input<bool?>? multiproviderEnabled,
  final pulumi.Input<List<AiGatewayOtel>?>? otels,
  required final pulumi.Input<int> rateLimitingInterval,
  required final pulumi.Input<int> rateLimitingLimit,

  /// Available values: "fixed", "sliding".
  final pulumi.Input<String?>? rateLimitingTechnique,

  /// Backoff strategy for retry delays
  /// Available values: "constant", "linear", "exponential".
  final pulumi.Input<String?>? retryBackoff,

  /// Delay between retry attempts in milliseconds (0-60000)
  final pulumi.Input<int?>? retryDelay,

  /// Maximum number of retry attempts for failed requests (1-5)
  final pulumi.Input<int?>? retryMaxAttempts,
  final pulumi.Input<AiGatewaySpendLimits?>? spendLimits,

  /// Secrets Store used by this gateway. Omit on update to keep the current store. Cannot be cleared while stored keys or secret references depend on it.
  final pulumi.Input<String?>? storeId,
  final pulumi.Input<AiGatewayStripe?>? stripe,

  /// Controls how Workers AI inference calls routed through this gateway are billed. 'postpaid' bills the account directly through Workers AI; 'unified' deducts credits via AI Gateway using neuron-based pricing and delegates billing to AI Gateway.
  /// Available values: "postpaid", "unified".
  final pulumi.Input<String?>? workersAiBillingMode,
  final pulumi.Input<bool?>? zdr,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'aiGatewayId': aiGatewayId,
      'authentication': ?authentication,
      'byokOnly': ?byokOnly,
      'cacheInvalidateOnUpdate': cacheInvalidateOnUpdate,
      'cacheTtl': cacheTtl,
      'collectLogs': collectLogs,
      'dlp':
          ?pulumi.Input.mapOptionalInputValue<
            AiGatewayDlp,
            Map<String, dynamic>
          >(dlp, (value) => value.toMap()),
      'guardrails':
          ?pulumi.Input.mapOptionalInputValue<
            AiGatewayGuardrails,
            Map<String, dynamic>
          >(guardrails, (value) => value.toMap()),
      'logClassification': ?logClassification,
      'logManagement': ?logManagement,
      'logManagementStrategy': ?logManagementStrategy,
      'logpush': ?logpush,
      'logpushPublicKey': ?logpushPublicKey,
      'multiproviderEnabled': ?multiproviderEnabled,
      'otels':
          ?pulumi.Input.mapOptionalInputValue<
            List<AiGatewayOtel>,
            List<Map<String, dynamic>>
          >(
            otels,
            (value) =>
                pulumi.Input.encodeList<AiGatewayOtel, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'rateLimitingInterval': rateLimitingInterval,
      'rateLimitingLimit': rateLimitingLimit,
      'rateLimitingTechnique': ?rateLimitingTechnique,
      'retryBackoff': ?retryBackoff,
      'retryDelay': ?retryDelay,
      'retryMaxAttempts': ?retryMaxAttempts,
      'spendLimits':
          ?pulumi.Input.mapOptionalInputValue<
            AiGatewaySpendLimits,
            Map<String, dynamic>
          >(spendLimits, (value) => value.toMap()),
      'storeId': ?storeId,
      'stripe':
          ?pulumi.Input.mapOptionalInputValue<
            AiGatewayStripe,
            Map<String, dynamic>
          >(stripe, (value) => value.toMap()),
      'workersAiBillingMode': ?workersAiBillingMode,
      'zdr': ?zdr,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      aiGatewayId: pulumi.decodeInput(map['aiGatewayId'], pulumi.decodeString),
      authentication: pulumi.decodeOptionalInput(
        map['authentication'],
        pulumi.decodeBool,
      ),
      byokOnly: pulumi.decodeOptionalInput(map['byokOnly'], pulumi.decodeBool),
      cacheInvalidateOnUpdate: pulumi.decodeInput(
        map['cacheInvalidateOnUpdate'],
        pulumi.decodeBool,
      ),
      cacheTtl: pulumi.decodeInput(map['cacheTtl'], pulumi.decodeInt),
      collectLogs: pulumi.decodeInput(map['collectLogs'], pulumi.decodeBool),
      dlp: pulumi.decodeOptionalObjectInput(map['dlp'], AiGatewayDlp.fromMap),
      guardrails: pulumi.decodeOptionalObjectInput(
        map['guardrails'],
        AiGatewayGuardrails.fromMap,
      ),
      logClassification: pulumi.decodeOptionalInput(
        map['logClassification'],
        pulumi.decodeBool,
      ),
      logManagement: pulumi.decodeOptionalInput(
        map['logManagement'],
        pulumi.decodeInt,
      ),
      logManagementStrategy: pulumi.decodeOptionalInput(
        map['logManagementStrategy'],
        pulumi.decodeString,
      ),
      logpush: pulumi.decodeOptionalInput(map['logpush'], pulumi.decodeBool),
      logpushPublicKey: pulumi.decodeOptionalInput(
        map['logpushPublicKey'],
        pulumi.decodeString,
      ),
      multiproviderEnabled: pulumi.decodeOptionalInput(
        map['multiproviderEnabled'],
        pulumi.decodeBool,
      ),
      otels: pulumi.decodeOptionalInput(
        map['otels'],
        (value) => pulumi.decodeObjectList(value, AiGatewayOtel.fromMap),
      ),
      rateLimitingInterval: pulumi.decodeInput(
        map['rateLimitingInterval'],
        pulumi.decodeInt,
      ),
      rateLimitingLimit: pulumi.decodeInput(
        map['rateLimitingLimit'],
        pulumi.decodeInt,
      ),
      rateLimitingTechnique: pulumi.decodeOptionalInput(
        map['rateLimitingTechnique'],
        pulumi.decodeString,
      ),
      retryBackoff: pulumi.decodeOptionalInput(
        map['retryBackoff'],
        pulumi.decodeString,
      ),
      retryDelay: pulumi.decodeOptionalInput(
        map['retryDelay'],
        pulumi.decodeInt,
      ),
      retryMaxAttempts: pulumi.decodeOptionalInput(
        map['retryMaxAttempts'],
        pulumi.decodeInt,
      ),
      spendLimits: pulumi.decodeOptionalObjectInput(
        map['spendLimits'],
        AiGatewaySpendLimits.fromMap,
      ),
      storeId: pulumi.decodeOptionalInput(map['storeId'], pulumi.decodeString),
      stripe: pulumi.decodeOptionalObjectInput(
        map['stripe'],
        AiGatewayStripe.fromMap,
      ),
      workersAiBillingMode: pulumi.decodeOptionalInput(
        map['workersAiBillingMode'],
        pulumi.decodeString,
      ),
      zdr: pulumi.decodeOptionalInput(map['zdr'], pulumi.decodeBool),
    );
  }
}
