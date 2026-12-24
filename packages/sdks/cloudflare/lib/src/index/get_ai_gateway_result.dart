// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_ai_gateway_dlp.dart';
import 'get_ai_gateway_filter.dart';
import 'get_ai_gateway_guardrails.dart';
import 'get_ai_gateway_otel.dart';
import 'get_ai_gateway_spend_limits.dart';
import 'get_ai_gateway_stripe.dart';

/// Result data returned by getAiGateway.
class const GetAiGatewayResult({
  final String? accountId,

  /// Require authentication for gateway access. New gateways must have authentication enabled. Once enabled, authentication cannot be disabled.
  final bool? authentication,

  /// Requires customer-provided provider credentials and prevents fallback to Unified Billing.
  final bool? byokOnly,
  final bool? cacheInvalidateOnUpdate,
  final int? cacheTtl,
  final bool? collectLogs,
  final String? createdAt,
  final GetAiGatewayDlp? dlp,

  /// FedRAMP compliance level: fedramp-medium or fedramp-high.
  /// Available values: "fedramp-medium", "fedramp-high".
  final String? fedrampLevel,

  /// FedRAMP enforcement mode. "prefer" prioritizes compliant connectors but allows fallback. "require" strictly filters.
  /// Available values: "prefer", "require".
  final String? fedrampMode,
  final GetAiGatewayFilter? filter,
  final GetAiGatewayGuardrails? guardrails,

  /// Unique identifier of the AI Gateway within the account.
  final String? id,

  /// Identifier of the AI Gateway that never changes and is never reused, even after the gateway is deleted. Accepted in place of the gateway ID in any gateway path.
  final String? internalId,
  final bool? isDefault,
  final bool? logClassification,
  final int? logManagement,

  /// Available values: "STOP*INSERTING", "DELETE*OLDEST".
  final String? logManagementStrategy,
  final bool? logpush,
  final String? logpushPublicKey,
  final String? modifiedAt,

  /// Lets requests to a model use every provider that serves it. When off, a model uses only the providers it launched with, so a provider added later receives none of its traffic. A request that names providers (the cf-aig-allowed-providers header or routing.allowedProviders) can still use any of them. Model aliases (custom/) are not restricted.
  final bool? multiproviderEnabled,
  final List<GetAiGatewayOtel>? otels,
  final int? rateLimitingInterval,
  final int? rateLimitingLimit,

  /// Available values: "fixed", "sliding".
  final String? rateLimitingTechnique,

  /// Backoff strategy for retry delays
  /// Available values: "constant", "linear", "exponential".
  final String? retryBackoff,

  /// Delay between retry attempts in milliseconds (0-60000)
  final int? retryDelay,

  /// Maximum number of retry attempts for failed requests (1-5)
  final int? retryMaxAttempts,
  final GetAiGatewaySpendLimits? spendLimits,

  /// Secrets Store used by this gateway. Omit on update to keep the current store. Cannot be cleared while stored keys or secret references depend on it.
  final String? storeId,
  final GetAiGatewayStripe? stripe,

  /// Controls how Workers AI inference calls routed through this gateway are billed. 'postpaid' bills the account directly through Workers AI; 'unified' deducts credits via AI Gateway using neuron-based pricing and delegates billing to AI Gateway.
  /// Available values: "postpaid", "unified".
  final String? workersAiBillingMode,
  final bool? zdr,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'authentication': ?authentication,
      'byokOnly': ?byokOnly,
      'cacheInvalidateOnUpdate': ?cacheInvalidateOnUpdate,
      'cacheTtl': ?cacheTtl,
      'collectLogs': ?collectLogs,
      'createdAt': ?createdAt,
      'dlp': ?dlp?.toMap(),
      'fedrampLevel': ?fedrampLevel,
      'fedrampMode': ?fedrampMode,
      'filter': ?filter?.toMap(),
      'guardrails': ?guardrails?.toMap(),
      'id': ?id,
      'internalId': ?internalId,
      'isDefault': ?isDefault,
      'logClassification': ?logClassification,
      'logManagement': ?logManagement,
      'logManagementStrategy': ?logManagementStrategy,
      'logpush': ?logpush,
      'logpushPublicKey': ?logpushPublicKey,
      'modifiedAt': ?modifiedAt,
      'multiproviderEnabled': ?multiproviderEnabled,
      'otels': ?switch (otels) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetAiGatewayOtel, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'rateLimitingInterval': ?rateLimitingInterval,
      'rateLimitingLimit': ?rateLimitingLimit,
      'rateLimitingTechnique': ?rateLimitingTechnique,
      'retryBackoff': ?retryBackoff,
      'retryDelay': ?retryDelay,
      'retryMaxAttempts': ?retryMaxAttempts,
      'spendLimits': ?spendLimits?.toMap(),
      'storeId': ?storeId,
      'stripe': ?stripe?.toMap(),
      'workersAiBillingMode': ?workersAiBillingMode,
      'zdr': ?zdr,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      authentication: pulumi.decodeOptional(
        map['authentication'],
        pulumi.decodeBool,
      ),
      byokOnly: pulumi.decodeOptional(map['byokOnly'], pulumi.decodeBool),
      cacheInvalidateOnUpdate: pulumi.decodeOptional(
        map['cacheInvalidateOnUpdate'],
        pulumi.decodeBool,
      ),
      cacheTtl: pulumi.decodeOptional(map['cacheTtl'], pulumi.decodeInt),
      collectLogs: pulumi.decodeOptional(map['collectLogs'], pulumi.decodeBool),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      dlp: pulumi.decodeNullableObject(map['dlp'], GetAiGatewayDlp.fromMap),
      fedrampLevel: pulumi.decodeOptional(
        map['fedrampLevel'],
        pulumi.decodeString,
      ),
      fedrampMode: pulumi.decodeOptional(
        map['fedrampMode'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetAiGatewayFilter.fromMap,
      ),
      guardrails: pulumi.decodeNullableObject(
        map['guardrails'],
        GetAiGatewayGuardrails.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      internalId: pulumi.decodeOptional(map['internalId'], pulumi.decodeString),
      isDefault: pulumi.decodeOptional(map['isDefault'], pulumi.decodeBool),
      logClassification: pulumi.decodeOptional(
        map['logClassification'],
        pulumi.decodeBool,
      ),
      logManagement: pulumi.decodeOptional(
        map['logManagement'],
        pulumi.decodeInt,
      ),
      logManagementStrategy: pulumi.decodeOptional(
        map['logManagementStrategy'],
        pulumi.decodeString,
      ),
      logpush: pulumi.decodeOptional(map['logpush'], pulumi.decodeBool),
      logpushPublicKey: pulumi.decodeOptional(
        map['logpushPublicKey'],
        pulumi.decodeString,
      ),
      modifiedAt: pulumi.decodeOptional(map['modifiedAt'], pulumi.decodeString),
      multiproviderEnabled: pulumi.decodeOptional(
        map['multiproviderEnabled'],
        pulumi.decodeBool,
      ),
      otels: pulumi.decodeOptional(
        map['otels'],
        (value) => pulumi.decodeObjectList(value, GetAiGatewayOtel.fromMap),
      ),
      rateLimitingInterval: pulumi.decodeOptional(
        map['rateLimitingInterval'],
        pulumi.decodeInt,
      ),
      rateLimitingLimit: pulumi.decodeOptional(
        map['rateLimitingLimit'],
        pulumi.decodeInt,
      ),
      rateLimitingTechnique: pulumi.decodeOptional(
        map['rateLimitingTechnique'],
        pulumi.decodeString,
      ),
      retryBackoff: pulumi.decodeOptional(
        map['retryBackoff'],
        pulumi.decodeString,
      ),
      retryDelay: pulumi.decodeOptional(map['retryDelay'], pulumi.decodeInt),
      retryMaxAttempts: pulumi.decodeOptional(
        map['retryMaxAttempts'],
        pulumi.decodeInt,
      ),
      spendLimits: pulumi.decodeNullableObject(
        map['spendLimits'],
        GetAiGatewaySpendLimits.fromMap,
      ),
      storeId: pulumi.decodeOptional(map['storeId'], pulumi.decodeString),
      stripe: pulumi.decodeNullableObject(
        map['stripe'],
        GetAiGatewayStripe.fromMap,
      ),
      workersAiBillingMode: pulumi.decodeOptional(
        map['workersAiBillingMode'],
        pulumi.decodeString,
      ),
      zdr: pulumi.decodeOptional(map['zdr'], pulumi.decodeBool),
    );
  }
}
