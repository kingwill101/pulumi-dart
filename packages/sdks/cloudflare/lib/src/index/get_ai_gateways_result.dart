// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'get_ai_gateways_result_dlp.dart';
import 'get_ai_gateways_result_guardrails.dart';
import 'get_ai_gateways_result_otel.dart';
import 'get_ai_gateways_result_spend_limits.dart';
import 'get_ai_gateways_result_stripe.dart';

class GetAiGatewaysResult {
  /// Require authentication for gateway access. New gateways must have authentication enabled. Once enabled, authentication cannot be disabled.
  final pulumi.Input<bool> authentication;
  /// Requires customer-provided provider credentials and prevents fallback to Unified Billing.
  final pulumi.Input<bool> byokOnly;
  final pulumi.Input<bool> cacheInvalidateOnUpdate;
  final pulumi.Input<int> cacheTtl;
  final pulumi.Input<bool> collectLogs;
  final pulumi.Input<String> createdAt;
  final pulumi.Input<GetAiGatewaysResultDlp> dlp;
  /// FedRAMP compliance level: fedramp-medium or fedramp-high.
  /// Available values: "fedramp-medium", "fedramp-high".
  final pulumi.Input<String> fedrampLevel;
  /// FedRAMP enforcement mode. "prefer" prioritizes compliant connectors but allows fallback. "require" strictly filters.
  /// Available values: "prefer", "require".
  final pulumi.Input<String> fedrampMode;
  final pulumi.Input<GetAiGatewaysResultGuardrails> guardrails;
  /// Unique identifier of the AI Gateway within the account.
  final pulumi.Input<String> id;
  /// Identifier of the AI Gateway that never changes and is never reused, even after the gateway is deleted. Accepted in place of the gateway ID in any gateway path.
  final pulumi.Input<String> internalId;
  final pulumi.Input<bool> isDefault;
  final pulumi.Input<bool> logClassification;
  final pulumi.Input<int> logManagement;
  /// Available values: "STOP*INSERTING", "DELETE*OLDEST".
  final pulumi.Input<String> logManagementStrategy;
  final pulumi.Input<bool> logpush;
  final pulumi.Input<String> logpushPublicKey;
  final pulumi.Input<String> modifiedAt;
  /// Lets requests to a model use every provider that serves it. When off, a model uses only the providers it launched with, so a provider added later receives none of its traffic. A request that names providers (the cf-aig-allowed-providers header or routing.allowedProviders) can still use any of them. Model aliases (custom/) are not restricted.
  final pulumi.Input<bool> multiproviderEnabled;
  final pulumi.Input<List<GetAiGatewaysResultOtel>> otels;
  final pulumi.Input<int> rateLimitingInterval;
  final pulumi.Input<int> rateLimitingLimit;
  /// Available values: "fixed", "sliding".
  final pulumi.Input<String> rateLimitingTechnique;
  /// Backoff strategy for retry delays
  /// Available values: "constant", "linear", "exponential".
  final pulumi.Input<String> retryBackoff;
  /// Delay between retry attempts in milliseconds (0-60000)
  final pulumi.Input<int> retryDelay;
  /// Maximum number of retry attempts for failed requests (1-5)
  final pulumi.Input<int> retryMaxAttempts;
  final pulumi.Input<GetAiGatewaysResultSpendLimits> spendLimits;
  /// Secrets Store used by this gateway. Omit on update to keep the current store. Cannot be cleared while stored keys or secret references depend on it.
  final pulumi.Input<String> storeId;
  final pulumi.Input<GetAiGatewaysResultStripe> stripe;
  /// Controls how Workers AI inference calls routed through this gateway are billed. 'postpaid' bills the account directly through Workers AI; 'unified' deducts credits via AI Gateway using neuron-based pricing and delegates billing to AI Gateway.
  /// Available values: "postpaid", "unified".
  final pulumi.Input<String> workersAiBillingMode;
  final pulumi.Input<bool> zdr;

  /// Creates a new [GetAiGatewaysResult].
  /// [authentication] Require authentication for gateway access. New gateways must have authentication enabled. Once enabled, authentication cannot be disabled.
  /// [byokOnly] Requires customer-provided provider credentials and prevents fallback to Unified Billing.
  /// [cacheInvalidateOnUpdate] Required.
  /// [cacheTtl] Required.
  /// [collectLogs] Required.
  /// [createdAt] Required.
  /// [dlp] Required.
  /// [fedrampLevel] FedRAMP compliance level: fedramp-medium or fedramp-high.
  /// [fedrampMode] FedRAMP enforcement mode. "prefer" prioritizes compliant connectors but allows fallback. "require" strictly filters.
  /// [guardrails] Required.
  /// [id] Unique identifier of the AI Gateway within the account.
  /// [internalId] Identifier of the AI Gateway that never changes and is never reused, even after the gateway is deleted. Accepted in place of the gateway ID in any gateway path.
  /// [isDefault] Required.
  /// [logClassification] Required.
  /// [logManagement] Required.
  /// [logManagementStrategy] Available values: "STOP*INSERTING", "DELETE*OLDEST".
  /// [logpush] Required.
  /// [logpushPublicKey] Required.
  /// [modifiedAt] Required.
  /// [multiproviderEnabled] Lets requests to a model use every provider that serves it. When off, a model uses only the providers it launched with, so a provider added later receives none of its traffic. A request that names providers (the cf-aig-allowed-providers header or routing.allowedProviders) can still use any of them. Model aliases (custom/) are not restricted.
  /// [otels] Required.
  /// [rateLimitingInterval] Required.
  /// [rateLimitingLimit] Required.
  /// [rateLimitingTechnique] Available values: "fixed", "sliding".
  /// [retryBackoff] Backoff strategy for retry delays
  /// [retryDelay] Delay between retry attempts in milliseconds (0-60000)
  /// [retryMaxAttempts] Maximum number of retry attempts for failed requests (1-5)
  /// [spendLimits] Required.
  /// [storeId] Secrets Store used by this gateway. Omit on update to keep the current store. Cannot be cleared while stored keys or secret references depend on it.
  /// [stripe] Required.
  /// [workersAiBillingMode] Controls how Workers AI inference calls routed through this gateway are billed. 'postpaid' bills the account directly through Workers AI; 'unified' deducts credits via AI Gateway using neuron-based pricing and delegates billing to AI Gateway.
  /// [zdr] Required.
  const GetAiGatewaysResult({
    required this.authentication,
    required this.byokOnly,
    required this.cacheInvalidateOnUpdate,
    required this.cacheTtl,
    required this.collectLogs,
    required this.createdAt,
    required this.dlp,
    required this.fedrampLevel,
    required this.fedrampMode,
    required this.guardrails,
    required this.id,
    required this.internalId,
    required this.isDefault,
    required this.logClassification,
    required this.logManagement,
    required this.logManagementStrategy,
    required this.logpush,
    required this.logpushPublicKey,
    required this.modifiedAt,
    required this.multiproviderEnabled,
    required this.otels,
    required this.rateLimitingInterval,
    required this.rateLimitingLimit,
    required this.rateLimitingTechnique,
    required this.retryBackoff,
    required this.retryDelay,
    required this.retryMaxAttempts,
    required this.spendLimits,
    required this.storeId,
    required this.stripe,
    required this.workersAiBillingMode,
    required this.zdr,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication': authentication,
      'byokOnly': byokOnly,
      'cacheInvalidateOnUpdate': cacheInvalidateOnUpdate,
      'cacheTtl': cacheTtl,
      'collectLogs': collectLogs,
      'createdAt': createdAt,
      'dlp': pulumi.Input.mapInputValue<GetAiGatewaysResultDlp, Map<String, dynamic>>(dlp, (value) => value.toMap()),
      'fedrampLevel': fedrampLevel,
      'fedrampMode': fedrampMode,
      'guardrails': pulumi.Input.mapInputValue<GetAiGatewaysResultGuardrails, Map<String, dynamic>>(guardrails, (value) => value.toMap()),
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
      'otels': pulumi.Input.mapInputValue<List<GetAiGatewaysResultOtel>, List<Map<String, dynamic>>>(otels, (value) => pulumi.Input.encodeList<GetAiGatewaysResultOtel, Map<String, dynamic>>(value, (value) => value.toMap())),
      'rateLimitingInterval': rateLimitingInterval,
      'rateLimitingLimit': rateLimitingLimit,
      'rateLimitingTechnique': rateLimitingTechnique,
      'retryBackoff': retryBackoff,
      'retryDelay': retryDelay,
      'retryMaxAttempts': retryMaxAttempts,
      'spendLimits': pulumi.Input.mapInputValue<GetAiGatewaysResultSpendLimits, Map<String, dynamic>>(spendLimits, (value) => value.toMap()),
      'storeId': storeId,
      'stripe': pulumi.Input.mapInputValue<GetAiGatewaysResultStripe, Map<String, dynamic>>(stripe, (value) => value.toMap()),
      'workersAiBillingMode': workersAiBillingMode,
      'zdr': zdr,
    };
  }

  factory GetAiGatewaysResult.fromMap(Map<String, dynamic> map) {
    return GetAiGatewaysResult(
      authentication: pulumi.Input.fromValue(map['authentication'] as bool),
      byokOnly: pulumi.Input.fromValue(map['byokOnly'] as bool),
      cacheInvalidateOnUpdate: pulumi.Input.fromValue(map['cacheInvalidateOnUpdate'] as bool),
      cacheTtl: pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(map['cacheTtl'])),
      collectLogs: pulumi.Input.fromValue(map['collectLogs'] as bool),
      createdAt: pulumi.Input.fromValue(map['createdAt'] as String),
      dlp: pulumi.Input.fromValue(GetAiGatewaysResultDlp.fromMap((map['dlp']! as Map).cast<String, dynamic>())),
      fedrampLevel: pulumi.Input.fromValue(map['fedrampLevel'] as String),
      fedrampMode: pulumi.Input.fromValue(map['fedrampMode'] as String),
      guardrails: pulumi.Input.fromValue(GetAiGatewaysResultGuardrails.fromMap((map['guardrails']! as Map).cast<String, dynamic>())),
      id: pulumi.Input.fromValue(map['id'] as String),
      internalId: pulumi.Input.fromValue(map['internalId'] as String),
      isDefault: pulumi.Input.fromValue(map['isDefault'] as bool),
      logClassification: pulumi.Input.fromValue(map['logClassification'] as bool),
      logManagement: pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(map['logManagement'])),
      logManagementStrategy: pulumi.Input.fromValue(map['logManagementStrategy'] as String),
      logpush: pulumi.Input.fromValue(map['logpush'] as bool),
      logpushPublicKey: pulumi.Input.fromValue(map['logpushPublicKey'] as String),
      modifiedAt: pulumi.Input.fromValue(map['modifiedAt'] as String),
      multiproviderEnabled: pulumi.Input.fromValue(map['multiproviderEnabled'] as bool),
      otels: pulumi.Input.fromValue(pulumi.Input.decodeList<GetAiGatewaysResultOtel>(map['otels']!, (value) => GetAiGatewaysResultOtel.fromMap((value as Map).cast<String, dynamic>()))),
      rateLimitingInterval: pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(map['rateLimitingInterval'])),
      rateLimitingLimit: pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(map['rateLimitingLimit'])),
      rateLimitingTechnique: pulumi.Input.fromValue(map['rateLimitingTechnique'] as String),
      retryBackoff: pulumi.Input.fromValue(map['retryBackoff'] as String),
      retryDelay: pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(map['retryDelay'])),
      retryMaxAttempts: pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(map['retryMaxAttempts'])),
      spendLimits: pulumi.Input.fromValue(GetAiGatewaysResultSpendLimits.fromMap((map['spendLimits']! as Map).cast<String, dynamic>())),
      storeId: pulumi.Input.fromValue(map['storeId'] as String),
      stripe: pulumi.Input.fromValue(GetAiGatewaysResultStripe.fromMap((map['stripe']! as Map).cast<String, dynamic>())),
      workersAiBillingMode: pulumi.Input.fromValue(map['workersAiBillingMode'] as String),
      zdr: pulumi.Input.fromValue(map['zdr'] as bool),
    );
  }
}
