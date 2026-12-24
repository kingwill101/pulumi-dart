import 'package:pulumi/pulumi.dart' as pulumi;

import 'delivery_rule_cache_expiration_action_response.dart';
import 'delivery_rule_cache_key_query_string_action_response.dart';
import 'delivery_rule_client_port_condition_response.dart';
import 'delivery_rule_cookies_condition_response.dart';
import 'delivery_rule_host_name_condition_response.dart';
import 'delivery_rule_http_version_condition_response.dart';
import 'delivery_rule_is_device_condition_response.dart';
import 'delivery_rule_post_args_condition_response.dart';
import 'delivery_rule_query_string_condition_response.dart';
import 'delivery_rule_remote_address_condition_response.dart';
import 'delivery_rule_request_body_condition_response.dart';
import 'delivery_rule_request_header_action_response.dart';
import 'delivery_rule_request_header_condition_response.dart';
import 'delivery_rule_request_method_condition_response.dart';
import 'delivery_rule_request_scheme_condition_response.dart';
import 'delivery_rule_request_uri_condition_response.dart';
import 'delivery_rule_response_header_action_response.dart';
import 'delivery_rule_route_configuration_override_action_response.dart';
import 'delivery_rule_server_port_condition_response.dart';
import 'delivery_rule_socket_addr_condition_response.dart';
import 'delivery_rule_ssl_protocol_condition_response.dart';
import 'delivery_rule_url_file_extension_condition_response.dart';
import 'delivery_rule_url_file_name_condition_response.dart';
import 'delivery_rule_url_path_condition_response.dart';
import 'origin_group_override_action_response.dart';
import 'system_data_response.dart';
import 'url_redirect_action_response.dart';
import 'url_rewrite_action_response.dart';
import 'url_signing_action_response.dart';

/// Result data returned by getRule.
class GetRuleResult {
  /// A list of actions that are executed when all the conditions of a rule are satisfied.
  final List<dynamic>? actions;

  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// A list of conditions that must be matched for the actions to be executed
  final List<dynamic>? conditions;
  final String? deploymentStatus;

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id;

  /// If this rule is a match should the rules engine continue running the remaining rules or stop. If not present, defaults to Continue.
  final String? matchProcessingBehavior;

  /// The name of the resource
  final String? name;

  /// The order in which the rules are applied for the endpoint. Possible values {0,1,2,3,………}. A rule with a lesser order will be applied before a rule with a greater order. Rule with order 0 is a special rule. It does not require any condition and actions listed in it will always be applied.
  final int? order;

  /// Provisioning status
  final String? provisioningState;

  /// The name of the rule set containing the rule.
  final String? ruleSetName;

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData;

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type;

  /// Creates a new [GetRuleResult].
  /// [actions] A list of actions that are executed when all the conditions of a rule are satisfied.
  /// [azureApiVersion] The Azure API version of the resource.
  /// [conditions] A list of conditions that must be matched for the actions to be executed
  /// [deploymentStatus] Optional.
  /// [id] Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  /// [matchProcessingBehavior] If this rule is a match should the rules engine continue running the remaining rules or stop. If not present, defaults to Continue.
  /// [name] The name of the resource
  /// [order] The order in which the rules are applied for the endpoint. Possible values {0,1,2,3,………}. A rule with a lesser order will be applied before a rule with a greater order. Rule with order 0 is a special rule. It does not require any condition and actions listed in it will always be applied.
  /// [provisioningState] Provisioning status
  /// [ruleSetName] The name of the rule set containing the rule.
  /// [systemData] Azure Resource Manager metadata containing createdBy and modifiedBy information.
  /// [type] The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  new({
    this.actions,
    this.azureApiVersion,
    this.conditions,
    this.deploymentStatus,
    this.id,
    String? matchProcessingBehavior,
    this.name,
    this.order,
    this.provisioningState,
    this.ruleSetName,
    this.systemData,
    this.type,
  }) : matchProcessingBehavior = matchProcessingBehavior ?? 'Continue';

  /// Typed view of [actions].
  List<GetRuleResultActionsUnion>? get actionsValue =>
      pulumi.decodeOptional<List<GetRuleResultActionsUnion>>(
        actions,
        (items) => pulumi.decodeList<GetRuleResultActionsUnion>(
          items,
          GetRuleResultActionsUnion.fromValue,
        ),
      );

  /// Typed view of [conditions].
  List<GetRuleResultConditionsUnion>? get conditionsValue =>
      pulumi.decodeOptional<List<GetRuleResultConditionsUnion>>(
        conditions,
        (items) => pulumi.decodeList<GetRuleResultConditionsUnion>(
          items,
          GetRuleResultConditionsUnion.fromValue,
        ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions': ?actions,
      'azureApiVersion': ?azureApiVersion,
      'conditions': ?conditions,
      'deploymentStatus': ?deploymentStatus,
      'id': ?id,
      'matchProcessingBehavior': ?matchProcessingBehavior,
      'name': ?name,
      'order': ?order,
      'provisioningState': ?provisioningState,
      'ruleSetName': ?ruleSetName,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeOptional(
        map['actions'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      conditions: pulumi.decodeOptional(
        map['conditions'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      deploymentStatus: pulumi.decodeOptional(
        map['deploymentStatus'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      matchProcessingBehavior: pulumi.decodeOptional(
        map['matchProcessingBehavior'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      order: pulumi.decodeOptional(map['order'], pulumi.decodeInt),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      ruleSetName: pulumi.decodeOptional(
        map['ruleSetName'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'name' wire property.
sealed class GetRuleResultActionsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetRuleResultActionsUnion item => item,
    DeliveryRuleCacheExpirationActionResponse item =>
      GetRuleResultActionsUnionAsDeliveryRuleCacheExpirationActionResponse(
        item,
      ),
    DeliveryRuleCacheKeyQueryStringActionResponse item =>
      GetRuleResultActionsUnionAsDeliveryRuleCacheKeyQueryStringActionResponse(
        item,
      ),
    DeliveryRuleRequestHeaderActionResponse item =>
      GetRuleResultActionsUnionAsDeliveryRuleRequestHeaderActionResponse(item),
    DeliveryRuleResponseHeaderActionResponse item =>
      GetRuleResultActionsUnionAsDeliveryRuleResponseHeaderActionResponse(item),
    OriginGroupOverrideActionResponse item =>
      GetRuleResultActionsUnionAsOriginGroupOverrideActionResponse(item),
    DeliveryRuleRouteConfigurationOverrideActionResponse item =>
      GetRuleResultActionsUnionAsDeliveryRuleRouteConfigurationOverrideActionResponse(
        item,
      ),
    UrlRedirectActionResponse item =>
      GetRuleResultActionsUnionAsUrlRedirectActionResponse(item),
    UrlRewriteActionResponse item =>
      GetRuleResultActionsUnionAsUrlRewriteActionResponse(item),
    UrlSigningActionResponse item =>
      GetRuleResultActionsUnionAsUrlSigningActionResponse(item),
    Map map => pulumi.decodeObject(map, GetRuleResultActionsUnion.fromMap),
    _ => throw FormatException('Invalid GetRuleResultActionsUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['name']) {
    'CacheExpiration' =>
      GetRuleResultActionsUnionAsDeliveryRuleCacheExpirationActionResponse(
        DeliveryRuleCacheExpirationActionResponse.fromMap(map),
      ),
    'CacheKeyQueryString' =>
      GetRuleResultActionsUnionAsDeliveryRuleCacheKeyQueryStringActionResponse(
        DeliveryRuleCacheKeyQueryStringActionResponse.fromMap(map),
      ),
    'ModifyRequestHeader' =>
      GetRuleResultActionsUnionAsDeliveryRuleRequestHeaderActionResponse(
        DeliveryRuleRequestHeaderActionResponse.fromMap(map),
      ),
    'ModifyResponseHeader' =>
      GetRuleResultActionsUnionAsDeliveryRuleResponseHeaderActionResponse(
        DeliveryRuleResponseHeaderActionResponse.fromMap(map),
      ),
    'OriginGroupOverride' =>
      GetRuleResultActionsUnionAsOriginGroupOverrideActionResponse(
        OriginGroupOverrideActionResponse.fromMap(map),
      ),
    'RouteConfigurationOverride' =>
      GetRuleResultActionsUnionAsDeliveryRuleRouteConfigurationOverrideActionResponse(
        DeliveryRuleRouteConfigurationOverrideActionResponse.fromMap(map),
      ),
    'UrlRedirect' => GetRuleResultActionsUnionAsUrlRedirectActionResponse(
      UrlRedirectActionResponse.fromMap(map),
    ),
    'UrlRewrite' => GetRuleResultActionsUnionAsUrlRewriteActionResponse(
      UrlRewriteActionResponse.fromMap(map),
    ),
    'UrlSigning' => GetRuleResultActionsUnionAsUrlSigningActionResponse(
      UrlSigningActionResponse.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown GetRuleResultActionsUnion discriminator',
    ),
  };
}

final class const GetRuleResultActionsUnionAsDeliveryRuleCacheExpirationActionResponse(
  final DeliveryRuleCacheExpirationActionResponse value,
) extends GetRuleResultActionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'CacheExpiration', ...value.toMap()};
}

final class const GetRuleResultActionsUnionAsDeliveryRuleCacheKeyQueryStringActionResponse(
  final DeliveryRuleCacheKeyQueryStringActionResponse value,
) extends GetRuleResultActionsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'name': 'CacheKeyQueryString',
    ...value.toMap(),
  };
}

final class const GetRuleResultActionsUnionAsDeliveryRuleRequestHeaderActionResponse(
  final DeliveryRuleRequestHeaderActionResponse value,
) extends GetRuleResultActionsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'name': 'ModifyRequestHeader',
    ...value.toMap(),
  };
}

final class const GetRuleResultActionsUnionAsDeliveryRuleResponseHeaderActionResponse(
  final DeliveryRuleResponseHeaderActionResponse value,
) extends GetRuleResultActionsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'name': 'ModifyResponseHeader',
    ...value.toMap(),
  };
}

final class const GetRuleResultActionsUnionAsOriginGroupOverrideActionResponse(
  final OriginGroupOverrideActionResponse value,
) extends GetRuleResultActionsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'name': 'OriginGroupOverride',
    ...value.toMap(),
  };
}

final class const GetRuleResultActionsUnionAsDeliveryRuleRouteConfigurationOverrideActionResponse(
  final DeliveryRuleRouteConfigurationOverrideActionResponse value,
) extends GetRuleResultActionsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'name': 'RouteConfigurationOverride',
    ...value.toMap(),
  };
}

final class const GetRuleResultActionsUnionAsUrlRedirectActionResponse(
  final UrlRedirectActionResponse value,
) extends GetRuleResultActionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'UrlRedirect', ...value.toMap()};
}

final class const GetRuleResultActionsUnionAsUrlRewriteActionResponse(
  final UrlRewriteActionResponse value,
) extends GetRuleResultActionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'UrlRewrite', ...value.toMap()};
}

final class const GetRuleResultActionsUnionAsUrlSigningActionResponse(
  final UrlSigningActionResponse value,
) extends GetRuleResultActionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'UrlSigning', ...value.toMap()};
}

/// Typed variants selected by the 'name' wire property.
sealed class GetRuleResultConditionsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetRuleResultConditionsUnion item => item,
    DeliveryRuleClientPortConditionResponse item =>
      GetRuleResultConditionsUnionAsDeliveryRuleClientPortConditionResponse(
        item,
      ),
    DeliveryRuleCookiesConditionResponse item =>
      GetRuleResultConditionsUnionAsDeliveryRuleCookiesConditionResponse(item),
    DeliveryRuleHostNameConditionResponse item =>
      GetRuleResultConditionsUnionAsDeliveryRuleHostNameConditionResponse(item),
    DeliveryRuleHttpVersionConditionResponse item =>
      GetRuleResultConditionsUnionAsDeliveryRuleHttpVersionConditionResponse(
        item,
      ),
    DeliveryRuleIsDeviceConditionResponse item =>
      GetRuleResultConditionsUnionAsDeliveryRuleIsDeviceConditionResponse(item),
    DeliveryRulePostArgsConditionResponse item =>
      GetRuleResultConditionsUnionAsDeliveryRulePostArgsConditionResponse(item),
    DeliveryRuleQueryStringConditionResponse item =>
      GetRuleResultConditionsUnionAsDeliveryRuleQueryStringConditionResponse(
        item,
      ),
    DeliveryRuleRemoteAddressConditionResponse item =>
      GetRuleResultConditionsUnionAsDeliveryRuleRemoteAddressConditionResponse(
        item,
      ),
    DeliveryRuleRequestBodyConditionResponse item =>
      GetRuleResultConditionsUnionAsDeliveryRuleRequestBodyConditionResponse(
        item,
      ),
    DeliveryRuleRequestHeaderConditionResponse item =>
      GetRuleResultConditionsUnionAsDeliveryRuleRequestHeaderConditionResponse(
        item,
      ),
    DeliveryRuleRequestMethodConditionResponse item =>
      GetRuleResultConditionsUnionAsDeliveryRuleRequestMethodConditionResponse(
        item,
      ),
    DeliveryRuleRequestSchemeConditionResponse item =>
      GetRuleResultConditionsUnionAsDeliveryRuleRequestSchemeConditionResponse(
        item,
      ),
    DeliveryRuleRequestUriConditionResponse item =>
      GetRuleResultConditionsUnionAsDeliveryRuleRequestUriConditionResponse(
        item,
      ),
    DeliveryRuleServerPortConditionResponse item =>
      GetRuleResultConditionsUnionAsDeliveryRuleServerPortConditionResponse(
        item,
      ),
    DeliveryRuleSocketAddrConditionResponse item =>
      GetRuleResultConditionsUnionAsDeliveryRuleSocketAddrConditionResponse(
        item,
      ),
    DeliveryRuleSslProtocolConditionResponse item =>
      GetRuleResultConditionsUnionAsDeliveryRuleSslProtocolConditionResponse(
        item,
      ),
    DeliveryRuleUrlFileExtensionConditionResponse item =>
      GetRuleResultConditionsUnionAsDeliveryRuleUrlFileExtensionConditionResponse(
        item,
      ),
    DeliveryRuleUrlFileNameConditionResponse item =>
      GetRuleResultConditionsUnionAsDeliveryRuleUrlFileNameConditionResponse(
        item,
      ),
    DeliveryRuleUrlPathConditionResponse item =>
      GetRuleResultConditionsUnionAsDeliveryRuleUrlPathConditionResponse(item),
    Map map => pulumi.decodeObject(map, GetRuleResultConditionsUnion.fromMap),
    _ => throw FormatException('Invalid GetRuleResultConditionsUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['name']) {
    'ClientPort' =>
      GetRuleResultConditionsUnionAsDeliveryRuleClientPortConditionResponse(
        DeliveryRuleClientPortConditionResponse.fromMap(map),
      ),
    'Cookies' =>
      GetRuleResultConditionsUnionAsDeliveryRuleCookiesConditionResponse(
        DeliveryRuleCookiesConditionResponse.fromMap(map),
      ),
    'HostName' =>
      GetRuleResultConditionsUnionAsDeliveryRuleHostNameConditionResponse(
        DeliveryRuleHostNameConditionResponse.fromMap(map),
      ),
    'HttpVersion' =>
      GetRuleResultConditionsUnionAsDeliveryRuleHttpVersionConditionResponse(
        DeliveryRuleHttpVersionConditionResponse.fromMap(map),
      ),
    'IsDevice' =>
      GetRuleResultConditionsUnionAsDeliveryRuleIsDeviceConditionResponse(
        DeliveryRuleIsDeviceConditionResponse.fromMap(map),
      ),
    'PostArgs' =>
      GetRuleResultConditionsUnionAsDeliveryRulePostArgsConditionResponse(
        DeliveryRulePostArgsConditionResponse.fromMap(map),
      ),
    'QueryString' =>
      GetRuleResultConditionsUnionAsDeliveryRuleQueryStringConditionResponse(
        DeliveryRuleQueryStringConditionResponse.fromMap(map),
      ),
    'RemoteAddress' =>
      GetRuleResultConditionsUnionAsDeliveryRuleRemoteAddressConditionResponse(
        DeliveryRuleRemoteAddressConditionResponse.fromMap(map),
      ),
    'RequestBody' =>
      GetRuleResultConditionsUnionAsDeliveryRuleRequestBodyConditionResponse(
        DeliveryRuleRequestBodyConditionResponse.fromMap(map),
      ),
    'RequestHeader' =>
      GetRuleResultConditionsUnionAsDeliveryRuleRequestHeaderConditionResponse(
        DeliveryRuleRequestHeaderConditionResponse.fromMap(map),
      ),
    'RequestMethod' =>
      GetRuleResultConditionsUnionAsDeliveryRuleRequestMethodConditionResponse(
        DeliveryRuleRequestMethodConditionResponse.fromMap(map),
      ),
    'RequestScheme' =>
      GetRuleResultConditionsUnionAsDeliveryRuleRequestSchemeConditionResponse(
        DeliveryRuleRequestSchemeConditionResponse.fromMap(map),
      ),
    'RequestUri' =>
      GetRuleResultConditionsUnionAsDeliveryRuleRequestUriConditionResponse(
        DeliveryRuleRequestUriConditionResponse.fromMap(map),
      ),
    'ServerPort' =>
      GetRuleResultConditionsUnionAsDeliveryRuleServerPortConditionResponse(
        DeliveryRuleServerPortConditionResponse.fromMap(map),
      ),
    'SocketAddr' =>
      GetRuleResultConditionsUnionAsDeliveryRuleSocketAddrConditionResponse(
        DeliveryRuleSocketAddrConditionResponse.fromMap(map),
      ),
    'SslProtocol' =>
      GetRuleResultConditionsUnionAsDeliveryRuleSslProtocolConditionResponse(
        DeliveryRuleSslProtocolConditionResponse.fromMap(map),
      ),
    'UrlFileExtension' =>
      GetRuleResultConditionsUnionAsDeliveryRuleUrlFileExtensionConditionResponse(
        DeliveryRuleUrlFileExtensionConditionResponse.fromMap(map),
      ),
    'UrlFileName' =>
      GetRuleResultConditionsUnionAsDeliveryRuleUrlFileNameConditionResponse(
        DeliveryRuleUrlFileNameConditionResponse.fromMap(map),
      ),
    'UrlPath' =>
      GetRuleResultConditionsUnionAsDeliveryRuleUrlPathConditionResponse(
        DeliveryRuleUrlPathConditionResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetRuleResultConditionsUnion discriminator',
    ),
  };
}

final class const GetRuleResultConditionsUnionAsDeliveryRuleClientPortConditionResponse(
  final DeliveryRuleClientPortConditionResponse value,
) extends GetRuleResultConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'ClientPort', ...value.toMap()};
}

final class const GetRuleResultConditionsUnionAsDeliveryRuleCookiesConditionResponse(
  final DeliveryRuleCookiesConditionResponse value,
) extends GetRuleResultConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'Cookies', ...value.toMap()};
}

final class const GetRuleResultConditionsUnionAsDeliveryRuleHostNameConditionResponse(
  final DeliveryRuleHostNameConditionResponse value,
) extends GetRuleResultConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'HostName', ...value.toMap()};
}

final class const GetRuleResultConditionsUnionAsDeliveryRuleHttpVersionConditionResponse(
  final DeliveryRuleHttpVersionConditionResponse value,
) extends GetRuleResultConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'HttpVersion', ...value.toMap()};
}

final class const GetRuleResultConditionsUnionAsDeliveryRuleIsDeviceConditionResponse(
  final DeliveryRuleIsDeviceConditionResponse value,
) extends GetRuleResultConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'IsDevice', ...value.toMap()};
}

final class const GetRuleResultConditionsUnionAsDeliveryRulePostArgsConditionResponse(
  final DeliveryRulePostArgsConditionResponse value,
) extends GetRuleResultConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'PostArgs', ...value.toMap()};
}

final class const GetRuleResultConditionsUnionAsDeliveryRuleQueryStringConditionResponse(
  final DeliveryRuleQueryStringConditionResponse value,
) extends GetRuleResultConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'QueryString', ...value.toMap()};
}

final class const GetRuleResultConditionsUnionAsDeliveryRuleRemoteAddressConditionResponse(
  final DeliveryRuleRemoteAddressConditionResponse value,
) extends GetRuleResultConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'RemoteAddress', ...value.toMap()};
}

final class const GetRuleResultConditionsUnionAsDeliveryRuleRequestBodyConditionResponse(
  final DeliveryRuleRequestBodyConditionResponse value,
) extends GetRuleResultConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'RequestBody', ...value.toMap()};
}

final class const GetRuleResultConditionsUnionAsDeliveryRuleRequestHeaderConditionResponse(
  final DeliveryRuleRequestHeaderConditionResponse value,
) extends GetRuleResultConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'RequestHeader', ...value.toMap()};
}

final class const GetRuleResultConditionsUnionAsDeliveryRuleRequestMethodConditionResponse(
  final DeliveryRuleRequestMethodConditionResponse value,
) extends GetRuleResultConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'RequestMethod', ...value.toMap()};
}

final class const GetRuleResultConditionsUnionAsDeliveryRuleRequestSchemeConditionResponse(
  final DeliveryRuleRequestSchemeConditionResponse value,
) extends GetRuleResultConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'RequestScheme', ...value.toMap()};
}

final class const GetRuleResultConditionsUnionAsDeliveryRuleRequestUriConditionResponse(
  final DeliveryRuleRequestUriConditionResponse value,
) extends GetRuleResultConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'RequestUri', ...value.toMap()};
}

final class const GetRuleResultConditionsUnionAsDeliveryRuleServerPortConditionResponse(
  final DeliveryRuleServerPortConditionResponse value,
) extends GetRuleResultConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'ServerPort', ...value.toMap()};
}

final class const GetRuleResultConditionsUnionAsDeliveryRuleSocketAddrConditionResponse(
  final DeliveryRuleSocketAddrConditionResponse value,
) extends GetRuleResultConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'SocketAddr', ...value.toMap()};
}

final class const GetRuleResultConditionsUnionAsDeliveryRuleSslProtocolConditionResponse(
  final DeliveryRuleSslProtocolConditionResponse value,
) extends GetRuleResultConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'SslProtocol', ...value.toMap()};
}

final class const GetRuleResultConditionsUnionAsDeliveryRuleUrlFileExtensionConditionResponse(
  final DeliveryRuleUrlFileExtensionConditionResponse value,
) extends GetRuleResultConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'name': 'UrlFileExtension',
    ...value.toMap(),
  };
}

final class const GetRuleResultConditionsUnionAsDeliveryRuleUrlFileNameConditionResponse(
  final DeliveryRuleUrlFileNameConditionResponse value,
) extends GetRuleResultConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'UrlFileName', ...value.toMap()};
}

final class const GetRuleResultConditionsUnionAsDeliveryRuleUrlPathConditionResponse(
  final DeliveryRuleUrlPathConditionResponse value,
) extends GetRuleResultConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'UrlPath', ...value.toMap()};
}
