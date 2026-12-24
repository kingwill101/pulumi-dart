import 'package:pulumi/pulumi.dart' as pulumi;

import 'delivery_rule_cache_expiration_action.dart';
import 'delivery_rule_cache_key_query_string_action.dart';
import 'delivery_rule_client_port_condition.dart';
import 'delivery_rule_cookies_condition.dart';
import 'delivery_rule_host_name_condition.dart';
import 'delivery_rule_http_version_condition.dart';
import 'delivery_rule_is_device_condition.dart';
import 'delivery_rule_post_args_condition.dart';
import 'delivery_rule_query_string_condition.dart';
import 'delivery_rule_remote_address_condition.dart';
import 'delivery_rule_request_body_condition.dart';
import 'delivery_rule_request_header_action.dart';
import 'delivery_rule_request_header_condition.dart';
import 'delivery_rule_request_method_condition.dart';
import 'delivery_rule_request_scheme_condition.dart';
import 'delivery_rule_request_uri_condition.dart';
import 'delivery_rule_response_header_action.dart';
import 'delivery_rule_route_configuration_override_action.dart';
import 'delivery_rule_server_port_condition.dart';
import 'delivery_rule_socket_addr_condition.dart';
import 'delivery_rule_ssl_protocol_condition.dart';
import 'delivery_rule_url_file_extension_condition.dart';
import 'delivery_rule_url_file_name_condition.dart';
import 'delivery_rule_url_path_condition.dart';
import 'origin_group_override_action.dart';
import 'url_redirect_action.dart';
import 'url_rewrite_action.dart';
import 'url_signing_action.dart';

/// {@template pulumi_cdn_rule_args_doc}
/// The set of arguments for Rule.
/// {@endtemplate}
/// {@macro pulumi_cdn_rule_args_doc}
class RuleArgs {
  /// A list of actions that are executed when all the conditions of a rule are satisfied.
  final pulumi.Input<List<dynamic>?>? actions;

  /// A list of conditions that must be matched for the actions to be executed
  final pulumi.Input<List<dynamic>?>? conditions;

  /// If this rule is a match should the rules engine continue running the remaining rules or stop. If not present, defaults to Continue.
  final pulumi.Input<dynamic>? matchProcessingBehavior;

  /// The order in which the rules are applied for the endpoint. Possible values {0,1,2,3,………}. A rule with a lesser order will be applied before a rule with a greater order. Rule with order 0 is a special rule. It does not require any condition and actions listed in it will always be applied.
  final pulumi.Input<int?>? order;

  /// Name of the Azure Front Door Standard or Azure Front Door Premium or CDN profile which is unique within the resource group.
  final pulumi.Input<String> profileName;

  /// The name of the resource group. The name is case insensitive.
  final pulumi.Input<String> resourceGroupName;

  /// Name of the delivery rule which is unique within the endpoint.
  final pulumi.Input<String?>? ruleName;

  /// Name of the rule set under the profile which is unique globally.
  final pulumi.Input<String> ruleSetName;

  /// Creates a new [RuleArgs].
  /// [actions] A list of actions that are executed when all the conditions of a rule are satisfied.
  /// [conditions] A list of conditions that must be matched for the actions to be executed
  /// [matchProcessingBehavior] If this rule is a match should the rules engine continue running the remaining rules or stop. If not present, defaults to Continue.
  /// [order] The order in which the rules are applied for the endpoint. Possible values {0,1,2,3,………}. A rule with a lesser order will be applied before a rule with a greater order. Rule with order 0 is a special rule. It does not require any condition and actions listed in it will always be applied.
  /// [profileName] Name of the Azure Front Door Standard or Azure Front Door Premium or CDN profile which is unique within the resource group.
  /// [resourceGroupName] The name of the resource group. The name is case insensitive.
  /// [ruleName] Name of the delivery rule which is unique within the endpoint.
  /// [ruleSetName] Name of the rule set under the profile which is unique globally.
  new({
    this.actions,
    this.conditions,
    pulumi.Input<dynamic>? matchProcessingBehavior,
    this.order,
    required this.profileName,
    required this.resourceGroupName,
    this.ruleName,
    required this.ruleSetName,
  }) : matchProcessingBehavior =
           matchProcessingBehavior ?? pulumi.Input.fromValue('Continue');

  /// Typed view of [actions].
  pulumi.Output<List<RuleArgsActionsUnion>?>? get actionsValue =>
      actions?.toOutput().apply<List<RuleArgsActionsUnion>?>(
        (value) => pulumi.decodeOptional<List<RuleArgsActionsUnion>>(
          value,
          (items) => pulumi.decodeList<RuleArgsActionsUnion>(
            items,
            RuleArgsActionsUnion.fromValue,
          ),
        ),
      );

  /// Typed view of [conditions].
  pulumi.Output<List<RuleArgsConditionsUnion>?>? get conditionsValue =>
      conditions?.toOutput().apply<List<RuleArgsConditionsUnion>?>(
        (value) => pulumi.decodeOptional<List<RuleArgsConditionsUnion>>(
          value,
          (items) => pulumi.decodeList<RuleArgsConditionsUnion>(
            items,
            RuleArgsConditionsUnion.fromValue,
          ),
        ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions': ?actions,
      'conditions': ?conditions,
      'matchProcessingBehavior': ?matchProcessingBehavior,
      'order': ?order,
      'profileName': profileName,
      'resourceGroupName': resourceGroupName,
      'ruleName': ?ruleName,
      'ruleSetName': ruleSetName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeOptionalInput(
        map['actions'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      conditions: pulumi.decodeOptionalInput(
        map['conditions'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      matchProcessingBehavior: pulumi.decodeOptionalInput(
        map['matchProcessingBehavior'],
        (value) => value,
      ),
      order: pulumi.decodeOptionalInput(map['order'], pulumi.decodeInt),
      profileName: pulumi.decodeInput(map['profileName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      ruleName: pulumi.decodeOptionalInput(
        map['ruleName'],
        pulumi.decodeString,
      ),
      ruleSetName: pulumi.decodeInput(map['ruleSetName'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'name' wire property.
sealed class RuleArgsActionsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    RuleArgsActionsUnion item => item,
    DeliveryRuleCacheExpirationAction item =>
      RuleArgsActionsUnionAsDeliveryRuleCacheExpirationAction(item),
    DeliveryRuleCacheKeyQueryStringAction item =>
      RuleArgsActionsUnionAsDeliveryRuleCacheKeyQueryStringAction(item),
    DeliveryRuleRequestHeaderAction item =>
      RuleArgsActionsUnionAsDeliveryRuleRequestHeaderAction(item),
    DeliveryRuleResponseHeaderAction item =>
      RuleArgsActionsUnionAsDeliveryRuleResponseHeaderAction(item),
    OriginGroupOverrideAction item =>
      RuleArgsActionsUnionAsOriginGroupOverrideAction(item),
    DeliveryRuleRouteConfigurationOverrideAction item =>
      RuleArgsActionsUnionAsDeliveryRuleRouteConfigurationOverrideAction(item),
    UrlRedirectAction item => RuleArgsActionsUnionAsUrlRedirectAction(item),
    UrlRewriteAction item => RuleArgsActionsUnionAsUrlRewriteAction(item),
    UrlSigningAction item => RuleArgsActionsUnionAsUrlSigningAction(item),
    Map map => pulumi.decodeObject(map, RuleArgsActionsUnion.fromMap),
    _ => throw FormatException('Invalid RuleArgsActionsUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['name']) {
    'CacheExpiration' =>
      RuleArgsActionsUnionAsDeliveryRuleCacheExpirationAction(
        DeliveryRuleCacheExpirationAction.fromMap(map),
      ),
    'CacheKeyQueryString' =>
      RuleArgsActionsUnionAsDeliveryRuleCacheKeyQueryStringAction(
        DeliveryRuleCacheKeyQueryStringAction.fromMap(map),
      ),
    'ModifyRequestHeader' =>
      RuleArgsActionsUnionAsDeliveryRuleRequestHeaderAction(
        DeliveryRuleRequestHeaderAction.fromMap(map),
      ),
    'ModifyResponseHeader' =>
      RuleArgsActionsUnionAsDeliveryRuleResponseHeaderAction(
        DeliveryRuleResponseHeaderAction.fromMap(map),
      ),
    'OriginGroupOverride' => RuleArgsActionsUnionAsOriginGroupOverrideAction(
      OriginGroupOverrideAction.fromMap(map),
    ),
    'RouteConfigurationOverride' =>
      RuleArgsActionsUnionAsDeliveryRuleRouteConfigurationOverrideAction(
        DeliveryRuleRouteConfigurationOverrideAction.fromMap(map),
      ),
    'UrlRedirect' => RuleArgsActionsUnionAsUrlRedirectAction(
      UrlRedirectAction.fromMap(map),
    ),
    'UrlRewrite' => RuleArgsActionsUnionAsUrlRewriteAction(
      UrlRewriteAction.fromMap(map),
    ),
    'UrlSigning' => RuleArgsActionsUnionAsUrlSigningAction(
      UrlSigningAction.fromMap(map),
    ),
    _ => throw FormatException('Unknown RuleArgsActionsUnion discriminator'),
  };
}

final class const RuleArgsActionsUnionAsDeliveryRuleCacheExpirationAction(
  final DeliveryRuleCacheExpirationAction value,
) extends RuleArgsActionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'CacheExpiration', ...value.toMap()};
}

final class const RuleArgsActionsUnionAsDeliveryRuleCacheKeyQueryStringAction(
  final DeliveryRuleCacheKeyQueryStringAction value,
) extends RuleArgsActionsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'name': 'CacheKeyQueryString',
    ...value.toMap(),
  };
}

final class const RuleArgsActionsUnionAsDeliveryRuleRequestHeaderAction(
  final DeliveryRuleRequestHeaderAction value,
) extends RuleArgsActionsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'name': 'ModifyRequestHeader',
    ...value.toMap(),
  };
}

final class const RuleArgsActionsUnionAsDeliveryRuleResponseHeaderAction(
  final DeliveryRuleResponseHeaderAction value,
) extends RuleArgsActionsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'name': 'ModifyResponseHeader',
    ...value.toMap(),
  };
}

final class const RuleArgsActionsUnionAsOriginGroupOverrideAction(
  final OriginGroupOverrideAction value,
) extends RuleArgsActionsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'name': 'OriginGroupOverride',
    ...value.toMap(),
  };
}

final class const RuleArgsActionsUnionAsDeliveryRuleRouteConfigurationOverrideAction(
  final DeliveryRuleRouteConfigurationOverrideAction value,
) extends RuleArgsActionsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'name': 'RouteConfigurationOverride',
    ...value.toMap(),
  };
}

final class const RuleArgsActionsUnionAsUrlRedirectAction(
  final UrlRedirectAction value,
) extends RuleArgsActionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'UrlRedirect', ...value.toMap()};
}

final class const RuleArgsActionsUnionAsUrlRewriteAction(
  final UrlRewriteAction value,
) extends RuleArgsActionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'UrlRewrite', ...value.toMap()};
}

final class const RuleArgsActionsUnionAsUrlSigningAction(
  final UrlSigningAction value,
) extends RuleArgsActionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'UrlSigning', ...value.toMap()};
}

/// Typed variants selected by the 'name' wire property.
sealed class RuleArgsConditionsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    RuleArgsConditionsUnion item => item,
    DeliveryRuleClientPortCondition item =>
      RuleArgsConditionsUnionAsDeliveryRuleClientPortCondition(item),
    DeliveryRuleCookiesCondition item =>
      RuleArgsConditionsUnionAsDeliveryRuleCookiesCondition(item),
    DeliveryRuleHostNameCondition item =>
      RuleArgsConditionsUnionAsDeliveryRuleHostNameCondition(item),
    DeliveryRuleHttpVersionCondition item =>
      RuleArgsConditionsUnionAsDeliveryRuleHttpVersionCondition(item),
    DeliveryRuleIsDeviceCondition item =>
      RuleArgsConditionsUnionAsDeliveryRuleIsDeviceCondition(item),
    DeliveryRulePostArgsCondition item =>
      RuleArgsConditionsUnionAsDeliveryRulePostArgsCondition(item),
    DeliveryRuleQueryStringCondition item =>
      RuleArgsConditionsUnionAsDeliveryRuleQueryStringCondition(item),
    DeliveryRuleRemoteAddressCondition item =>
      RuleArgsConditionsUnionAsDeliveryRuleRemoteAddressCondition(item),
    DeliveryRuleRequestBodyCondition item =>
      RuleArgsConditionsUnionAsDeliveryRuleRequestBodyCondition(item),
    DeliveryRuleRequestHeaderCondition item =>
      RuleArgsConditionsUnionAsDeliveryRuleRequestHeaderCondition(item),
    DeliveryRuleRequestMethodCondition item =>
      RuleArgsConditionsUnionAsDeliveryRuleRequestMethodCondition(item),
    DeliveryRuleRequestSchemeCondition item =>
      RuleArgsConditionsUnionAsDeliveryRuleRequestSchemeCondition(item),
    DeliveryRuleRequestUriCondition item =>
      RuleArgsConditionsUnionAsDeliveryRuleRequestUriCondition(item),
    DeliveryRuleServerPortCondition item =>
      RuleArgsConditionsUnionAsDeliveryRuleServerPortCondition(item),
    DeliveryRuleSocketAddrCondition item =>
      RuleArgsConditionsUnionAsDeliveryRuleSocketAddrCondition(item),
    DeliveryRuleSslProtocolCondition item =>
      RuleArgsConditionsUnionAsDeliveryRuleSslProtocolCondition(item),
    DeliveryRuleUrlFileExtensionCondition item =>
      RuleArgsConditionsUnionAsDeliveryRuleUrlFileExtensionCondition(item),
    DeliveryRuleUrlFileNameCondition item =>
      RuleArgsConditionsUnionAsDeliveryRuleUrlFileNameCondition(item),
    DeliveryRuleUrlPathCondition item =>
      RuleArgsConditionsUnionAsDeliveryRuleUrlPathCondition(item),
    Map map => pulumi.decodeObject(map, RuleArgsConditionsUnion.fromMap),
    _ => throw FormatException('Invalid RuleArgsConditionsUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['name']) {
    'ClientPort' => RuleArgsConditionsUnionAsDeliveryRuleClientPortCondition(
      DeliveryRuleClientPortCondition.fromMap(map),
    ),
    'Cookies' => RuleArgsConditionsUnionAsDeliveryRuleCookiesCondition(
      DeliveryRuleCookiesCondition.fromMap(map),
    ),
    'HostName' => RuleArgsConditionsUnionAsDeliveryRuleHostNameCondition(
      DeliveryRuleHostNameCondition.fromMap(map),
    ),
    'HttpVersion' => RuleArgsConditionsUnionAsDeliveryRuleHttpVersionCondition(
      DeliveryRuleHttpVersionCondition.fromMap(map),
    ),
    'IsDevice' => RuleArgsConditionsUnionAsDeliveryRuleIsDeviceCondition(
      DeliveryRuleIsDeviceCondition.fromMap(map),
    ),
    'PostArgs' => RuleArgsConditionsUnionAsDeliveryRulePostArgsCondition(
      DeliveryRulePostArgsCondition.fromMap(map),
    ),
    'QueryString' => RuleArgsConditionsUnionAsDeliveryRuleQueryStringCondition(
      DeliveryRuleQueryStringCondition.fromMap(map),
    ),
    'RemoteAddress' =>
      RuleArgsConditionsUnionAsDeliveryRuleRemoteAddressCondition(
        DeliveryRuleRemoteAddressCondition.fromMap(map),
      ),
    'RequestBody' => RuleArgsConditionsUnionAsDeliveryRuleRequestBodyCondition(
      DeliveryRuleRequestBodyCondition.fromMap(map),
    ),
    'RequestHeader' =>
      RuleArgsConditionsUnionAsDeliveryRuleRequestHeaderCondition(
        DeliveryRuleRequestHeaderCondition.fromMap(map),
      ),
    'RequestMethod' =>
      RuleArgsConditionsUnionAsDeliveryRuleRequestMethodCondition(
        DeliveryRuleRequestMethodCondition.fromMap(map),
      ),
    'RequestScheme' =>
      RuleArgsConditionsUnionAsDeliveryRuleRequestSchemeCondition(
        DeliveryRuleRequestSchemeCondition.fromMap(map),
      ),
    'RequestUri' => RuleArgsConditionsUnionAsDeliveryRuleRequestUriCondition(
      DeliveryRuleRequestUriCondition.fromMap(map),
    ),
    'ServerPort' => RuleArgsConditionsUnionAsDeliveryRuleServerPortCondition(
      DeliveryRuleServerPortCondition.fromMap(map),
    ),
    'SocketAddr' => RuleArgsConditionsUnionAsDeliveryRuleSocketAddrCondition(
      DeliveryRuleSocketAddrCondition.fromMap(map),
    ),
    'SslProtocol' => RuleArgsConditionsUnionAsDeliveryRuleSslProtocolCondition(
      DeliveryRuleSslProtocolCondition.fromMap(map),
    ),
    'UrlFileExtension' =>
      RuleArgsConditionsUnionAsDeliveryRuleUrlFileExtensionCondition(
        DeliveryRuleUrlFileExtensionCondition.fromMap(map),
      ),
    'UrlFileName' => RuleArgsConditionsUnionAsDeliveryRuleUrlFileNameCondition(
      DeliveryRuleUrlFileNameCondition.fromMap(map),
    ),
    'UrlPath' => RuleArgsConditionsUnionAsDeliveryRuleUrlPathCondition(
      DeliveryRuleUrlPathCondition.fromMap(map),
    ),
    _ => throw FormatException('Unknown RuleArgsConditionsUnion discriminator'),
  };
}

final class const RuleArgsConditionsUnionAsDeliveryRuleClientPortCondition(
  final DeliveryRuleClientPortCondition value,
) extends RuleArgsConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'ClientPort', ...value.toMap()};
}

final class const RuleArgsConditionsUnionAsDeliveryRuleCookiesCondition(
  final DeliveryRuleCookiesCondition value,
) extends RuleArgsConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'Cookies', ...value.toMap()};
}

final class const RuleArgsConditionsUnionAsDeliveryRuleHostNameCondition(
  final DeliveryRuleHostNameCondition value,
) extends RuleArgsConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'HostName', ...value.toMap()};
}

final class const RuleArgsConditionsUnionAsDeliveryRuleHttpVersionCondition(
  final DeliveryRuleHttpVersionCondition value,
) extends RuleArgsConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'HttpVersion', ...value.toMap()};
}

final class const RuleArgsConditionsUnionAsDeliveryRuleIsDeviceCondition(
  final DeliveryRuleIsDeviceCondition value,
) extends RuleArgsConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'IsDevice', ...value.toMap()};
}

final class const RuleArgsConditionsUnionAsDeliveryRulePostArgsCondition(
  final DeliveryRulePostArgsCondition value,
) extends RuleArgsConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'PostArgs', ...value.toMap()};
}

final class const RuleArgsConditionsUnionAsDeliveryRuleQueryStringCondition(
  final DeliveryRuleQueryStringCondition value,
) extends RuleArgsConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'QueryString', ...value.toMap()};
}

final class const RuleArgsConditionsUnionAsDeliveryRuleRemoteAddressCondition(
  final DeliveryRuleRemoteAddressCondition value,
) extends RuleArgsConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'RemoteAddress', ...value.toMap()};
}

final class const RuleArgsConditionsUnionAsDeliveryRuleRequestBodyCondition(
  final DeliveryRuleRequestBodyCondition value,
) extends RuleArgsConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'RequestBody', ...value.toMap()};
}

final class const RuleArgsConditionsUnionAsDeliveryRuleRequestHeaderCondition(
  final DeliveryRuleRequestHeaderCondition value,
) extends RuleArgsConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'RequestHeader', ...value.toMap()};
}

final class const RuleArgsConditionsUnionAsDeliveryRuleRequestMethodCondition(
  final DeliveryRuleRequestMethodCondition value,
) extends RuleArgsConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'RequestMethod', ...value.toMap()};
}

final class const RuleArgsConditionsUnionAsDeliveryRuleRequestSchemeCondition(
  final DeliveryRuleRequestSchemeCondition value,
) extends RuleArgsConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'RequestScheme', ...value.toMap()};
}

final class const RuleArgsConditionsUnionAsDeliveryRuleRequestUriCondition(
  final DeliveryRuleRequestUriCondition value,
) extends RuleArgsConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'RequestUri', ...value.toMap()};
}

final class const RuleArgsConditionsUnionAsDeliveryRuleServerPortCondition(
  final DeliveryRuleServerPortCondition value,
) extends RuleArgsConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'ServerPort', ...value.toMap()};
}

final class const RuleArgsConditionsUnionAsDeliveryRuleSocketAddrCondition(
  final DeliveryRuleSocketAddrCondition value,
) extends RuleArgsConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'SocketAddr', ...value.toMap()};
}

final class const RuleArgsConditionsUnionAsDeliveryRuleSslProtocolCondition(
  final DeliveryRuleSslProtocolCondition value,
) extends RuleArgsConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'SslProtocol', ...value.toMap()};
}

final class const RuleArgsConditionsUnionAsDeliveryRuleUrlFileExtensionCondition(
  final DeliveryRuleUrlFileExtensionCondition value,
) extends RuleArgsConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'name': 'UrlFileExtension',
    ...value.toMap(),
  };
}

final class const RuleArgsConditionsUnionAsDeliveryRuleUrlFileNameCondition(
  final DeliveryRuleUrlFileNameCondition value,
) extends RuleArgsConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'UrlFileName', ...value.toMap()};
}

final class const RuleArgsConditionsUnionAsDeliveryRuleUrlPathCondition(
  final DeliveryRuleUrlPathCondition value,
) extends RuleArgsConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'UrlPath', ...value.toMap()};
}
