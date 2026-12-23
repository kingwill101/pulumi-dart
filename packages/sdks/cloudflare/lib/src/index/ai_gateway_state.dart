// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'ai_gateway_dlp.dart';
import 'ai_gateway_guardrails.dart';
import 'ai_gateway_otel.dart';
import 'ai_gateway_spend_limits.dart';
import 'ai_gateway_stripe.dart';

/// Input properties used for looking up and filtering AiGateway resources.
class AiGatewayState {
  final pulumi.Input<String?>? accountId;
  /// Unique identifier of the AI Gateway within the account.
  final pulumi.Input<String?>? aiGatewayId;
  /// Require authentication for gateway access. New gateways must have authentication enabled. Once enabled, authentication cannot be disabled.
  final pulumi.Input<bool?>? authentication;
  /// Requires customer-provided provider credentials and prevents fallback to Unified Billing.
  final pulumi.Input<bool?>? byokOnly;
  final pulumi.Input<bool?>? cacheInvalidateOnUpdate;
  final pulumi.Input<int?>? cacheTtl;
  final pulumi.Input<bool?>? collectLogs;
  final pulumi.Input<String?>? createdAt;
  final pulumi.Input<AiGatewayDlp?>? dlp;
  /// FedRAMP compliance level: fedramp-medium or fedramp-high.
  /// Available values: "fedramp-medium", "fedramp-high".
  final pulumi.Input<String?>? fedrampLevel;
  /// FedRAMP enforcement mode. "prefer" prioritizes compliant connectors but allows fallback. "require" strictly filters.
  /// Available values: "prefer", "require".
  final pulumi.Input<String?>? fedrampMode;
  final pulumi.Input<AiGatewayGuardrails?>? guardrails;
  /// Identifier of the AI Gateway that never changes and is never reused, even after the gateway is deleted. Accepted in place of the gateway ID in any gateway path.
  final pulumi.Input<String?>? internalId;
  final pulumi.Input<bool?>? isDefault;
  final pulumi.Input<bool?>? logClassification;
  final pulumi.Input<int?>? logManagement;
  /// Available values: "STOP*INSERTING", "DELETE*OLDEST".
  final pulumi.Input<String?>? logManagementStrategy;
  final pulumi.Input<bool?>? logpush;
  final pulumi.Input<String?>? logpushPublicKey;
  final pulumi.Input<String?>? modifiedAt;
  /// Lets requests to a model use every provider that serves it. When off, a model uses only the providers it launched with, so a provider added later receives none of its traffic. A request that names providers (the cf-aig-allowed-providers header or routing.allowedProviders) can still use any of them. Model aliases (custom/) are not restricted.
  final pulumi.Input<bool?>? multiproviderEnabled;
  final pulumi.Input<List<AiGatewayOtel>?>? otels;
  final pulumi.Input<int?>? rateLimitingInterval;
  final pulumi.Input<int?>? rateLimitingLimit;
  /// Available values: "fixed", "sliding".
  final pulumi.Input<String?>? rateLimitingTechnique;
  /// Backoff strategy for retry delays
  /// Available values: "constant", "linear", "exponential".
  final pulumi.Input<String?>? retryBackoff;
  /// Delay between retry attempts in milliseconds (0-60000)
  final pulumi.Input<int?>? retryDelay;
  /// Maximum number of retry attempts for failed requests (1-5)
  final pulumi.Input<int?>? retryMaxAttempts;
  final pulumi.Input<AiGatewaySpendLimits?>? spendLimits;
  /// Secrets Store used by this gateway. Omit on update to keep the current store. Cannot be cleared while stored keys or secret references depend on it.
  final pulumi.Input<String?>? storeId;
  final pulumi.Input<AiGatewayStripe?>? stripe;
  /// Controls how Workers AI inference calls routed through this gateway are billed. 'postpaid' bills the account directly through Workers AI; 'unified' deducts credits via AI Gateway using neuron-based pricing and delegates billing to AI Gateway.
  /// Available values: "postpaid", "unified".
  final pulumi.Input<String?>? workersAiBillingMode;
  final pulumi.Input<bool?>? zdr;

  /// Creates a new [AiGatewayState].
  /// [accountId] Optional.
  /// [aiGatewayId] Unique identifier of the AI Gateway within the account.
  /// [authentication] Require authentication for gateway access. New gateways must have authentication enabled. Once enabled, authentication cannot be disabled.
  /// [byokOnly] Requires customer-provided provider credentials and prevents fallback to Unified Billing.
  /// [cacheInvalidateOnUpdate] Optional.
  /// [cacheTtl] Optional.
  /// [collectLogs] Optional.
  /// [createdAt] Optional.
  /// [dlp] Optional.
  /// [fedrampLevel] FedRAMP compliance level: fedramp-medium or fedramp-high.
  /// [fedrampMode] FedRAMP enforcement mode. "prefer" prioritizes compliant connectors but allows fallback. "require" strictly filters.
  /// [guardrails] Optional.
  /// [internalId] Identifier of the AI Gateway that never changes and is never reused, even after the gateway is deleted. Accepted in place of the gateway ID in any gateway path.
  /// [isDefault] Optional.
  /// [logClassification] Optional.
  /// [logManagement] Optional.
  /// [logManagementStrategy] Available values: "STOP*INSERTING", "DELETE*OLDEST".
  /// [logpush] Optional.
  /// [logpushPublicKey] Optional.
  /// [modifiedAt] Optional.
  /// [multiproviderEnabled] Lets requests to a model use every provider that serves it. When off, a model uses only the providers it launched with, so a provider added later receives none of its traffic. A request that names providers (the cf-aig-allowed-providers header or routing.allowedProviders) can still use any of them. Model aliases (custom/) are not restricted.
  /// [otels] Optional.
  /// [rateLimitingInterval] Optional.
  /// [rateLimitingLimit] Optional.
  /// [rateLimitingTechnique] Available values: "fixed", "sliding".
  /// [retryBackoff] Backoff strategy for retry delays
  /// [retryDelay] Delay between retry attempts in milliseconds (0-60000)
  /// [retryMaxAttempts] Maximum number of retry attempts for failed requests (1-5)
  /// [spendLimits] Optional.
  /// [storeId] Secrets Store used by this gateway. Omit on update to keep the current store. Cannot be cleared while stored keys or secret references depend on it.
  /// [stripe] Optional.
  /// [workersAiBillingMode] Controls how Workers AI inference calls routed through this gateway are billed. 'postpaid' bills the account directly through Workers AI; 'unified' deducts credits via AI Gateway using neuron-based pricing and delegates billing to AI Gateway.
  /// [zdr] Optional.
  const AiGatewayState({
    this.accountId,
    this.aiGatewayId,
    this.authentication,
    this.byokOnly,
    this.cacheInvalidateOnUpdate,
    this.cacheTtl,
    this.collectLogs,
    this.createdAt,
    this.dlp,
    this.fedrampLevel,
    this.fedrampMode,
    this.guardrails,
    this.internalId,
    this.isDefault,
    this.logClassification,
    this.logManagement,
    this.logManagementStrategy,
    this.logpush,
    this.logpushPublicKey,
    this.modifiedAt,
    this.multiproviderEnabled,
    this.otels,
    this.rateLimitingInterval,
    this.rateLimitingLimit,
    this.rateLimitingTechnique,
    this.retryBackoff,
    this.retryDelay,
    this.retryMaxAttempts,
    this.spendLimits,
    this.storeId,
    this.stripe,
    this.workersAiBillingMode,
    this.zdr,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'aiGatewayId': ?aiGatewayId,
      'authentication': ?authentication,
      'byokOnly': ?byokOnly,
      'cacheInvalidateOnUpdate': ?cacheInvalidateOnUpdate,
      'cacheTtl': ?cacheTtl,
      'collectLogs': ?collectLogs,
      'createdAt': ?createdAt,
      'dlp': ?pulumi.Input.mapOptionalInputValue<AiGatewayDlp, Map<String, dynamic>>(dlp, (value) => value.toMap()),
      'fedrampLevel': ?fedrampLevel,
      'fedrampMode': ?fedrampMode,
      'guardrails': ?pulumi.Input.mapOptionalInputValue<AiGatewayGuardrails, Map<String, dynamic>>(guardrails, (value) => value.toMap()),
      'internalId': ?internalId,
      'isDefault': ?isDefault,
      'logClassification': ?logClassification,
      'logManagement': ?logManagement,
      'logManagementStrategy': ?logManagementStrategy,
      'logpush': ?logpush,
      'logpushPublicKey': ?logpushPublicKey,
      'modifiedAt': ?modifiedAt,
      'multiproviderEnabled': ?multiproviderEnabled,
      'otels': ?pulumi.Input.mapOptionalInputValue<List<AiGatewayOtel>, List<Map<String, dynamic>>>(otels, (value) => pulumi.Input.encodeList<AiGatewayOtel, Map<String, dynamic>>(value, (value) => value.toMap())),
      'rateLimitingInterval': ?rateLimitingInterval,
      'rateLimitingLimit': ?rateLimitingLimit,
      'rateLimitingTechnique': ?rateLimitingTechnique,
      'retryBackoff': ?retryBackoff,
      'retryDelay': ?retryDelay,
      'retryMaxAttempts': ?retryMaxAttempts,
      'spendLimits': ?pulumi.Input.mapOptionalInputValue<AiGatewaySpendLimits, Map<String, dynamic>>(spendLimits, (value) => value.toMap()),
      'storeId': ?storeId,
      'stripe': ?pulumi.Input.mapOptionalInputValue<AiGatewayStripe, Map<String, dynamic>>(stripe, (value) => value.toMap()),
      'workersAiBillingMode': ?workersAiBillingMode,
      'zdr': ?zdr,
    };
  }

  factory AiGatewayState.fromMap(Map<String, dynamic> map) {
    return AiGatewayState(
      accountId: (() { final guardedValue = map['accountId']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      aiGatewayId: (() { final guardedValue = map['aiGatewayId']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      authentication: (() { final guardedValue = map['authentication']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as bool); })(),
      byokOnly: (() { final guardedValue = map['byokOnly']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as bool); })(),
      cacheInvalidateOnUpdate: (() { final guardedValue = map['cacheInvalidateOnUpdate']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as bool); })(),
      cacheTtl: (() { final guardedValue = map['cacheTtl']; if (guardedValue == null) return null; return pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue)); })(),
      collectLogs: (() { final guardedValue = map['collectLogs']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as bool); })(),
      createdAt: (() { final guardedValue = map['createdAt']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      dlp: (() { final guardedValue = map['dlp']; if (guardedValue == null) return null; return pulumi.Input.fromValue(AiGatewayDlp.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
      fedrampLevel: (() { final guardedValue = map['fedrampLevel']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      fedrampMode: (() { final guardedValue = map['fedrampMode']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      guardrails: (() { final guardedValue = map['guardrails']; if (guardedValue == null) return null; return pulumi.Input.fromValue(AiGatewayGuardrails.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
      internalId: (() { final guardedValue = map['internalId']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      isDefault: (() { final guardedValue = map['isDefault']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as bool); })(),
      logClassification: (() { final guardedValue = map['logClassification']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as bool); })(),
      logManagement: (() { final guardedValue = map['logManagement']; if (guardedValue == null) return null; return pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue)); })(),
      logManagementStrategy: (() { final guardedValue = map['logManagementStrategy']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      logpush: (() { final guardedValue = map['logpush']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as bool); })(),
      logpushPublicKey: (() { final guardedValue = map['logpushPublicKey']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      modifiedAt: (() { final guardedValue = map['modifiedAt']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      multiproviderEnabled: (() { final guardedValue = map['multiproviderEnabled']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as bool); })(),
      otels: (() { final guardedValue = map['otels']; if (guardedValue == null) return null; return pulumi.Input.fromValue(pulumi.Input.decodeList<AiGatewayOtel>(guardedValue, (value) => AiGatewayOtel.fromMap((value as Map).cast<String, dynamic>()))); })(),
      rateLimitingInterval: (() { final guardedValue = map['rateLimitingInterval']; if (guardedValue == null) return null; return pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue)); })(),
      rateLimitingLimit: (() { final guardedValue = map['rateLimitingLimit']; if (guardedValue == null) return null; return pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue)); })(),
      rateLimitingTechnique: (() { final guardedValue = map['rateLimitingTechnique']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      retryBackoff: (() { final guardedValue = map['retryBackoff']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      retryDelay: (() { final guardedValue = map['retryDelay']; if (guardedValue == null) return null; return pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue)); })(),
      retryMaxAttempts: (() { final guardedValue = map['retryMaxAttempts']; if (guardedValue == null) return null; return pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue)); })(),
      spendLimits: (() { final guardedValue = map['spendLimits']; if (guardedValue == null) return null; return pulumi.Input.fromValue(AiGatewaySpendLimits.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
      storeId: (() { final guardedValue = map['storeId']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      stripe: (() { final guardedValue = map['stripe']; if (guardedValue == null) return null; return pulumi.Input.fromValue(AiGatewayStripe.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
      workersAiBillingMode: (() { final guardedValue = map['workersAiBillingMode']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      zdr: (() { final guardedValue = map['zdr']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as bool); })(),
    );
  }
}
