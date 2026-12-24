// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_ai_gateways_result_dlp.dart';
import 'get_ai_gateways_result_guardrails.dart';
import 'get_ai_gateways_result_otel.dart';
import 'get_ai_gateways_result_spend_limits.dart';
import 'get_ai_gateways_result_stripe.dart';

class const GetAiGatewaysResult({
  /// Require authentication for gateway access. New gateways must have authentication enabled. Once enabled, authentication cannot be disabled.
  required final pulumi.Input<bool> authentication,

  /// Requires customer-provided provider credentials and prevents fallback to Unified Billing.
  required final pulumi.Input<bool> byokOnly,
  required final pulumi.Input<bool> cacheInvalidateOnUpdate,
  required final pulumi.Input<int> cacheTtl,
  required final pulumi.Input<bool> collectLogs,
  required final pulumi.Input<String> createdAt,
  required final pulumi.Input<GetAiGatewaysResultDlp> dlp,

  /// FedRAMP compliance level: fedramp-medium or fedramp-high.
  /// Available values: "fedramp-medium", "fedramp-high".
  required final pulumi.Input<String> fedrampLevel,

  /// FedRAMP enforcement mode. "prefer" prioritizes compliant connectors but allows fallback. "require" strictly filters.
  /// Available values: "prefer", "require".
  required final pulumi.Input<String> fedrampMode,
  required final pulumi.Input<GetAiGatewaysResultGuardrails> guardrails,

  /// Unique identifier of the AI Gateway within the account.
  required final pulumi.Input<String> id,

  /// Identifier of the AI Gateway that never changes and is never reused, even after the gateway is deleted. Accepted in place of the gateway ID in any gateway path.
  required final pulumi.Input<String> internalId,
  required final pulumi.Input<bool> isDefault,
  required final pulumi.Input<bool> logClassification,
  required final pulumi.Input<int> logManagement,

  /// Available values: "STOP*INSERTING", "DELETE*OLDEST".
  required final pulumi.Input<String> logManagementStrategy,
  required final pulumi.Input<bool> logpush,
  required final pulumi.Input<String> logpushPublicKey,
  required final pulumi.Input<String> modifiedAt,

  /// Lets requests to a model use every provider that serves it. When off, a model uses only the providers it launched with, so a provider added later receives none of its traffic. A request that names providers (the cf-aig-allowed-providers header or routing.allowedProviders) can still use any of them. Model aliases (custom/) are not restricted.
  required final pulumi.Input<bool> multiproviderEnabled,
  required final pulumi.Input<List<GetAiGatewaysResultOtel>> otels,
  required final pulumi.Input<int> rateLimitingInterval,
  required final pulumi.Input<int> rateLimitingLimit,

  /// Available values: "fixed", "sliding".
  required final pulumi.Input<String> rateLimitingTechnique,

  /// Backoff strategy for retry delays
  /// Available values: "constant", "linear", "exponential".
  required final pulumi.Input<String> retryBackoff,

  /// Delay between retry attempts in milliseconds (0-60000)
  required final pulumi.Input<int> retryDelay,

  /// Maximum number of retry attempts for failed requests (1-5)
  required final pulumi.Input<int> retryMaxAttempts,
  required final pulumi.Input<GetAiGatewaysResultSpendLimits> spendLimits,

  /// Secrets Store used by this gateway. Omit on update to keep the current store. Cannot be cleared while stored keys or secret references depend on it.
  required final pulumi.Input<String> storeId,
  required final pulumi.Input<GetAiGatewaysResultStripe> stripe,

  /// Controls how Workers AI inference calls routed through this gateway are billed. 'postpaid' bills the account directly through Workers AI; 'unified' deducts credits via AI Gateway using neuron-based pricing and delegates billing to AI Gateway.
  /// Available values: "postpaid", "unified".
  required final pulumi.Input<String> workersAiBillingMode,
  required final pulumi.Input<bool> zdr,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication': authentication,
      'byokOnly': byokOnly,
      'cacheInvalidateOnUpdate': cacheInvalidateOnUpdate,
      'cacheTtl': cacheTtl,
      'collectLogs': collectLogs,
      'createdAt': createdAt,
      'dlp':
          pulumi.Input.mapInputValue<
            GetAiGatewaysResultDlp,
            Map<String, dynamic>
          >(dlp, (value) => value.toMap()),
      'fedrampLevel': fedrampLevel,
      'fedrampMode': fedrampMode,
      'guardrails':
          pulumi.Input.mapInputValue<
            GetAiGatewaysResultGuardrails,
            Map<String, dynamic>
          >(guardrails, (value) => value.toMap()),
      'id': id,
      'internalId': internalId,
      'isDefault': isDefault,
      'logClassification': logClassification,
      'logManagement': logManagement,
      'logManagementStrategy': logManagementStrategy,
      'logpush': logpush,
      'logpushPublicKey': logpushPublicKey,
      'modifiedAt': modifiedAt,
      'multiproviderEnabled': multiproviderEnabled,
      'otels':
          pulumi.Input.mapInputValue<
            List<GetAiGatewaysResultOtel>,
            List<Map<String, dynamic>>
          >(
            otels,
            (value) =>
                pulumi.Input.encodeList<
                  GetAiGatewaysResultOtel,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'rateLimitingInterval': rateLimitingInterval,
      'rateLimitingLimit': rateLimitingLimit,
      'rateLimitingTechnique': rateLimitingTechnique,
      'retryBackoff': retryBackoff,
      'retryDelay': retryDelay,
      'retryMaxAttempts': retryMaxAttempts,
      'spendLimits':
          pulumi.Input.mapInputValue<
            GetAiGatewaysResultSpendLimits,
            Map<String, dynamic>
          >(spendLimits, (value) => value.toMap()),
      'storeId': storeId,
      'stripe':
          pulumi.Input.mapInputValue<
            GetAiGatewaysResultStripe,
            Map<String, dynamic>
          >(stripe, (value) => value.toMap()),
      'workersAiBillingMode': workersAiBillingMode,
      'zdr': zdr,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentication: pulumi.decodeInput(
        map['authentication'],
        pulumi.decodeBool,
      ),
      byokOnly: pulumi.decodeInput(map['byokOnly'], pulumi.decodeBool),
      cacheInvalidateOnUpdate: pulumi.decodeInput(
        map['cacheInvalidateOnUpdate'],
        pulumi.decodeBool,
      ),
      cacheTtl: pulumi.decodeInput(map['cacheTtl'], pulumi.decodeInt),
      collectLogs: pulumi.decodeInput(map['collectLogs'], pulumi.decodeBool),
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      dlp: pulumi.decodeObjectInput(map['dlp'], GetAiGatewaysResultDlp.fromMap),
      fedrampLevel: pulumi.decodeInput(
        map['fedrampLevel'],
        pulumi.decodeString,
      ),
      fedrampMode: pulumi.decodeInput(map['fedrampMode'], pulumi.decodeString),
      guardrails: pulumi.decodeObjectInput(
        map['guardrails'],
        GetAiGatewaysResultGuardrails.fromMap,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      internalId: pulumi.decodeInput(map['internalId'], pulumi.decodeString),
      isDefault: pulumi.decodeInput(map['isDefault'], pulumi.decodeBool),
      logClassification: pulumi.decodeInput(
        map['logClassification'],
        pulumi.decodeBool,
      ),
      logManagement: pulumi.decodeInput(map['logManagement'], pulumi.decodeInt),
      logManagementStrategy: pulumi.decodeInput(
        map['logManagementStrategy'],
        pulumi.decodeString,
      ),
      logpush: pulumi.decodeInput(map['logpush'], pulumi.decodeBool),
      logpushPublicKey: pulumi.decodeInput(
        map['logpushPublicKey'],
        pulumi.decodeString,
      ),
      modifiedAt: pulumi.decodeInput(map['modifiedAt'], pulumi.decodeString),
      multiproviderEnabled: pulumi.decodeInput(
        map['multiproviderEnabled'],
        pulumi.decodeBool,
      ),
      otels: pulumi.decodeInput(
        map['otels'],
        (value) =>
            pulumi.decodeObjectList(value, GetAiGatewaysResultOtel.fromMap),
      ),
      rateLimitingInterval: pulumi.decodeInput(
        map['rateLimitingInterval'],
        pulumi.decodeInt,
      ),
      rateLimitingLimit: pulumi.decodeInput(
        map['rateLimitingLimit'],
        pulumi.decodeInt,
      ),
      rateLimitingTechnique: pulumi.decodeInput(
        map['rateLimitingTechnique'],
        pulumi.decodeString,
      ),
      retryBackoff: pulumi.decodeInput(
        map['retryBackoff'],
        pulumi.decodeString,
      ),
      retryDelay: pulumi.decodeInput(map['retryDelay'], pulumi.decodeInt),
      retryMaxAttempts: pulumi.decodeInput(
        map['retryMaxAttempts'],
        pulumi.decodeInt,
      ),
      spendLimits: pulumi.decodeObjectInput(
        map['spendLimits'],
        GetAiGatewaysResultSpendLimits.fromMap,
      ),
      storeId: pulumi.decodeInput(map['storeId'], pulumi.decodeString),
      stripe: pulumi.decodeObjectInput(
        map['stripe'],
        GetAiGatewaysResultStripe.fromMap,
      ),
      workersAiBillingMode: pulumi.decodeInput(
        map['workersAiBillingMode'],
        pulumi.decodeString,
      ),
      zdr: pulumi.decodeInput(map['zdr'], pulumi.decodeBool),
    );
  }
}
