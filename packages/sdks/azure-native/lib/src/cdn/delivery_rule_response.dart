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
import 'url_redirect_action_response.dart';
import 'url_rewrite_action_response.dart';
import 'url_signing_action_response.dart';

/// A rule that specifies a set of actions and conditions
class const DeliveryRuleResponse({
  /// A list of actions that are executed when all the conditions of a rule are satisfied.
  required final pulumi.Input<List<dynamic>> actions,

  /// A list of conditions that must be matched for the actions to be executed
  final pulumi.Input<List<dynamic>?>? conditions,

  /// Name of the rule
  final pulumi.Input<String?>? name,

  /// The order in which the rules are applied for the endpoint. Possible values {0,1,2,3,………}. A rule with a lesser order will be applied before a rule with a greater order. Rule with order 0 is a special rule. It does not require any condition and actions listed in it will always be applied.
  required final pulumi.Input<int> order,
}) {
  /// Typed view of [actions].
  pulumi.Output<List<DeliveryRuleResponseActionsUnion>> get actionsValue =>
      actions.toOutput().apply<List<DeliveryRuleResponseActionsUnion>>(
        (items) => pulumi.decodeList<DeliveryRuleResponseActionsUnion>(
          items,
          DeliveryRuleResponseActionsUnion.fromValue,
        ),
      );

  /// Typed view of [conditions].
  pulumi.Output<List<DeliveryRuleResponseConditionsUnion>?>?
  get conditionsValue =>
      conditions?.toOutput().apply<List<DeliveryRuleResponseConditionsUnion>?>(
        (value) =>
            pulumi.decodeOptional<List<DeliveryRuleResponseConditionsUnion>>(
              value,
              (items) => pulumi.decodeList<DeliveryRuleResponseConditionsUnion>(
                items,
                DeliveryRuleResponseConditionsUnion.fromValue,
              ),
            ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions': actions,
      'conditions': ?conditions,
      'name': ?name,
      'order': order,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeInput(
        map['actions'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      conditions: pulumi.decodeOptionalInput(
        map['conditions'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      order: pulumi.decodeInput(map['order'], pulumi.decodeInt),
    );
  }
}

/// Typed variants selected by the 'name' wire property.
sealed class DeliveryRuleResponseActionsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    DeliveryRuleResponseActionsUnion item => item,
    DeliveryRuleCacheExpirationActionResponse item =>
      DeliveryRuleResponseActionsUnionAsDeliveryRuleCacheExpirationActionResponse(
        item,
      ),
    DeliveryRuleCacheKeyQueryStringActionResponse item =>
      DeliveryRuleResponseActionsUnionAsDeliveryRuleCacheKeyQueryStringActionResponse(
        item,
      ),
    DeliveryRuleRequestHeaderActionResponse item =>
      DeliveryRuleResponseActionsUnionAsDeliveryRuleRequestHeaderActionResponse(
        item,
      ),
    DeliveryRuleResponseHeaderActionResponse item =>
      DeliveryRuleResponseActionsUnionAsDeliveryRuleResponseHeaderActionResponse(
        item,
      ),
    OriginGroupOverrideActionResponse item =>
      DeliveryRuleResponseActionsUnionAsOriginGroupOverrideActionResponse(item),
    DeliveryRuleRouteConfigurationOverrideActionResponse item =>
      DeliveryRuleResponseActionsUnionAsDeliveryRuleRouteConfigurationOverrideActionResponse(
        item,
      ),
    UrlRedirectActionResponse item =>
      DeliveryRuleResponseActionsUnionAsUrlRedirectActionResponse(item),
    UrlRewriteActionResponse item =>
      DeliveryRuleResponseActionsUnionAsUrlRewriteActionResponse(item),
    UrlSigningActionResponse item =>
      DeliveryRuleResponseActionsUnionAsUrlSigningActionResponse(item),
    Map map => pulumi.decodeObject(
      map,
      DeliveryRuleResponseActionsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid DeliveryRuleResponseActionsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['name']) {
    'CacheExpiration' =>
      DeliveryRuleResponseActionsUnionAsDeliveryRuleCacheExpirationActionResponse(
        DeliveryRuleCacheExpirationActionResponse.fromMap(map),
      ),
    'CacheKeyQueryString' =>
      DeliveryRuleResponseActionsUnionAsDeliveryRuleCacheKeyQueryStringActionResponse(
        DeliveryRuleCacheKeyQueryStringActionResponse.fromMap(map),
      ),
    'ModifyRequestHeader' =>
      DeliveryRuleResponseActionsUnionAsDeliveryRuleRequestHeaderActionResponse(
        DeliveryRuleRequestHeaderActionResponse.fromMap(map),
      ),
    'ModifyResponseHeader' =>
      DeliveryRuleResponseActionsUnionAsDeliveryRuleResponseHeaderActionResponse(
        DeliveryRuleResponseHeaderActionResponse.fromMap(map),
      ),
    'OriginGroupOverride' =>
      DeliveryRuleResponseActionsUnionAsOriginGroupOverrideActionResponse(
        OriginGroupOverrideActionResponse.fromMap(map),
      ),
    'RouteConfigurationOverride' =>
      DeliveryRuleResponseActionsUnionAsDeliveryRuleRouteConfigurationOverrideActionResponse(
        DeliveryRuleRouteConfigurationOverrideActionResponse.fromMap(map),
      ),
    'UrlRedirect' =>
      DeliveryRuleResponseActionsUnionAsUrlRedirectActionResponse(
        UrlRedirectActionResponse.fromMap(map),
      ),
    'UrlRewrite' => DeliveryRuleResponseActionsUnionAsUrlRewriteActionResponse(
      UrlRewriteActionResponse.fromMap(map),
    ),
    'UrlSigning' => DeliveryRuleResponseActionsUnionAsUrlSigningActionResponse(
      UrlSigningActionResponse.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown DeliveryRuleResponseActionsUnion discriminator',
    ),
  };
}

final class const DeliveryRuleResponseActionsUnionAsDeliveryRuleCacheExpirationActionResponse(
  final DeliveryRuleCacheExpirationActionResponse value,
) extends DeliveryRuleResponseActionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'CacheExpiration', ...value.toMap()};
}

final class const DeliveryRuleResponseActionsUnionAsDeliveryRuleCacheKeyQueryStringActionResponse(
  final DeliveryRuleCacheKeyQueryStringActionResponse value,
) extends DeliveryRuleResponseActionsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'name': 'CacheKeyQueryString',
    ...value.toMap(),
  };
}

final class const DeliveryRuleResponseActionsUnionAsDeliveryRuleRequestHeaderActionResponse(
  final DeliveryRuleRequestHeaderActionResponse value,
) extends DeliveryRuleResponseActionsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'name': 'ModifyRequestHeader',
    ...value.toMap(),
  };
}

final class const DeliveryRuleResponseActionsUnionAsDeliveryRuleResponseHeaderActionResponse(
  final DeliveryRuleResponseHeaderActionResponse value,
) extends DeliveryRuleResponseActionsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'name': 'ModifyResponseHeader',
    ...value.toMap(),
  };
}

final class const DeliveryRuleResponseActionsUnionAsOriginGroupOverrideActionResponse(
  final OriginGroupOverrideActionResponse value,
) extends DeliveryRuleResponseActionsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'name': 'OriginGroupOverride',
    ...value.toMap(),
  };
}

final class const DeliveryRuleResponseActionsUnionAsDeliveryRuleRouteConfigurationOverrideActionResponse(
  final DeliveryRuleRouteConfigurationOverrideActionResponse value,
) extends DeliveryRuleResponseActionsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'name': 'RouteConfigurationOverride',
    ...value.toMap(),
  };
}

final class const DeliveryRuleResponseActionsUnionAsUrlRedirectActionResponse(
  final UrlRedirectActionResponse value,
) extends DeliveryRuleResponseActionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'UrlRedirect', ...value.toMap()};
}

final class const DeliveryRuleResponseActionsUnionAsUrlRewriteActionResponse(
  final UrlRewriteActionResponse value,
) extends DeliveryRuleResponseActionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'UrlRewrite', ...value.toMap()};
}

final class const DeliveryRuleResponseActionsUnionAsUrlSigningActionResponse(
  final UrlSigningActionResponse value,
) extends DeliveryRuleResponseActionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'UrlSigning', ...value.toMap()};
}

/// Typed variants selected by the 'name' wire property.
sealed class DeliveryRuleResponseConditionsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    DeliveryRuleResponseConditionsUnion item => item,
    DeliveryRuleClientPortConditionResponse item =>
      DeliveryRuleResponseConditionsUnionAsDeliveryRuleClientPortConditionResponse(
        item,
      ),
    DeliveryRuleCookiesConditionResponse item =>
      DeliveryRuleResponseConditionsUnionAsDeliveryRuleCookiesConditionResponse(
        item,
      ),
    DeliveryRuleHostNameConditionResponse item =>
      DeliveryRuleResponseConditionsUnionAsDeliveryRuleHostNameConditionResponse(
        item,
      ),
    DeliveryRuleHttpVersionConditionResponse item =>
      DeliveryRuleResponseConditionsUnionAsDeliveryRuleHttpVersionConditionResponse(
        item,
      ),
    DeliveryRuleIsDeviceConditionResponse item =>
      DeliveryRuleResponseConditionsUnionAsDeliveryRuleIsDeviceConditionResponse(
        item,
      ),
    DeliveryRulePostArgsConditionResponse item =>
      DeliveryRuleResponseConditionsUnionAsDeliveryRulePostArgsConditionResponse(
        item,
      ),
    DeliveryRuleQueryStringConditionResponse item =>
      DeliveryRuleResponseConditionsUnionAsDeliveryRuleQueryStringConditionResponse(
        item,
      ),
    DeliveryRuleRemoteAddressConditionResponse item =>
      DeliveryRuleResponseConditionsUnionAsDeliveryRuleRemoteAddressConditionResponse(
        item,
      ),
    DeliveryRuleRequestBodyConditionResponse item =>
      DeliveryRuleResponseConditionsUnionAsDeliveryRuleRequestBodyConditionResponse(
        item,
      ),
    DeliveryRuleRequestHeaderConditionResponse item =>
      DeliveryRuleResponseConditionsUnionAsDeliveryRuleRequestHeaderConditionResponse(
        item,
      ),
    DeliveryRuleRequestMethodConditionResponse item =>
      DeliveryRuleResponseConditionsUnionAsDeliveryRuleRequestMethodConditionResponse(
        item,
      ),
    DeliveryRuleRequestSchemeConditionResponse item =>
      DeliveryRuleResponseConditionsUnionAsDeliveryRuleRequestSchemeConditionResponse(
        item,
      ),
    DeliveryRuleRequestUriConditionResponse item =>
      DeliveryRuleResponseConditionsUnionAsDeliveryRuleRequestUriConditionResponse(
        item,
      ),
    DeliveryRuleServerPortConditionResponse item =>
      DeliveryRuleResponseConditionsUnionAsDeliveryRuleServerPortConditionResponse(
        item,
      ),
    DeliveryRuleSocketAddrConditionResponse item =>
      DeliveryRuleResponseConditionsUnionAsDeliveryRuleSocketAddrConditionResponse(
        item,
      ),
    DeliveryRuleSslProtocolConditionResponse item =>
      DeliveryRuleResponseConditionsUnionAsDeliveryRuleSslProtocolConditionResponse(
        item,
      ),
    DeliveryRuleUrlFileExtensionConditionResponse item =>
      DeliveryRuleResponseConditionsUnionAsDeliveryRuleUrlFileExtensionConditionResponse(
        item,
      ),
    DeliveryRuleUrlFileNameConditionResponse item =>
      DeliveryRuleResponseConditionsUnionAsDeliveryRuleUrlFileNameConditionResponse(
        item,
      ),
    DeliveryRuleUrlPathConditionResponse item =>
      DeliveryRuleResponseConditionsUnionAsDeliveryRuleUrlPathConditionResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      DeliveryRuleResponseConditionsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid DeliveryRuleResponseConditionsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['name']) {
    'ClientPort' =>
      DeliveryRuleResponseConditionsUnionAsDeliveryRuleClientPortConditionResponse(
        DeliveryRuleClientPortConditionResponse.fromMap(map),
      ),
    'Cookies' =>
      DeliveryRuleResponseConditionsUnionAsDeliveryRuleCookiesConditionResponse(
        DeliveryRuleCookiesConditionResponse.fromMap(map),
      ),
    'HostName' =>
      DeliveryRuleResponseConditionsUnionAsDeliveryRuleHostNameConditionResponse(
        DeliveryRuleHostNameConditionResponse.fromMap(map),
      ),
    'HttpVersion' =>
      DeliveryRuleResponseConditionsUnionAsDeliveryRuleHttpVersionConditionResponse(
        DeliveryRuleHttpVersionConditionResponse.fromMap(map),
      ),
    'IsDevice' =>
      DeliveryRuleResponseConditionsUnionAsDeliveryRuleIsDeviceConditionResponse(
        DeliveryRuleIsDeviceConditionResponse.fromMap(map),
      ),
    'PostArgs' =>
      DeliveryRuleResponseConditionsUnionAsDeliveryRulePostArgsConditionResponse(
        DeliveryRulePostArgsConditionResponse.fromMap(map),
      ),
    'QueryString' =>
      DeliveryRuleResponseConditionsUnionAsDeliveryRuleQueryStringConditionResponse(
        DeliveryRuleQueryStringConditionResponse.fromMap(map),
      ),
    'RemoteAddress' =>
      DeliveryRuleResponseConditionsUnionAsDeliveryRuleRemoteAddressConditionResponse(
        DeliveryRuleRemoteAddressConditionResponse.fromMap(map),
      ),
    'RequestBody' =>
      DeliveryRuleResponseConditionsUnionAsDeliveryRuleRequestBodyConditionResponse(
        DeliveryRuleRequestBodyConditionResponse.fromMap(map),
      ),
    'RequestHeader' =>
      DeliveryRuleResponseConditionsUnionAsDeliveryRuleRequestHeaderConditionResponse(
        DeliveryRuleRequestHeaderConditionResponse.fromMap(map),
      ),
    'RequestMethod' =>
      DeliveryRuleResponseConditionsUnionAsDeliveryRuleRequestMethodConditionResponse(
        DeliveryRuleRequestMethodConditionResponse.fromMap(map),
      ),
    'RequestScheme' =>
      DeliveryRuleResponseConditionsUnionAsDeliveryRuleRequestSchemeConditionResponse(
        DeliveryRuleRequestSchemeConditionResponse.fromMap(map),
      ),
    'RequestUri' =>
      DeliveryRuleResponseConditionsUnionAsDeliveryRuleRequestUriConditionResponse(
        DeliveryRuleRequestUriConditionResponse.fromMap(map),
      ),
    'ServerPort' =>
      DeliveryRuleResponseConditionsUnionAsDeliveryRuleServerPortConditionResponse(
        DeliveryRuleServerPortConditionResponse.fromMap(map),
      ),
    'SocketAddr' =>
      DeliveryRuleResponseConditionsUnionAsDeliveryRuleSocketAddrConditionResponse(
        DeliveryRuleSocketAddrConditionResponse.fromMap(map),
      ),
    'SslProtocol' =>
      DeliveryRuleResponseConditionsUnionAsDeliveryRuleSslProtocolConditionResponse(
        DeliveryRuleSslProtocolConditionResponse.fromMap(map),
      ),
    'UrlFileExtension' =>
      DeliveryRuleResponseConditionsUnionAsDeliveryRuleUrlFileExtensionConditionResponse(
        DeliveryRuleUrlFileExtensionConditionResponse.fromMap(map),
      ),
    'UrlFileName' =>
      DeliveryRuleResponseConditionsUnionAsDeliveryRuleUrlFileNameConditionResponse(
        DeliveryRuleUrlFileNameConditionResponse.fromMap(map),
      ),
    'UrlPath' =>
      DeliveryRuleResponseConditionsUnionAsDeliveryRuleUrlPathConditionResponse(
        DeliveryRuleUrlPathConditionResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown DeliveryRuleResponseConditionsUnion discriminator',
    ),
  };
}

final class const DeliveryRuleResponseConditionsUnionAsDeliveryRuleClientPortConditionResponse(
  final DeliveryRuleClientPortConditionResponse value,
) extends DeliveryRuleResponseConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'ClientPort', ...value.toMap()};
}

final class const DeliveryRuleResponseConditionsUnionAsDeliveryRuleCookiesConditionResponse(
  final DeliveryRuleCookiesConditionResponse value,
) extends DeliveryRuleResponseConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'Cookies', ...value.toMap()};
}

final class const DeliveryRuleResponseConditionsUnionAsDeliveryRuleHostNameConditionResponse(
  final DeliveryRuleHostNameConditionResponse value,
) extends DeliveryRuleResponseConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'HostName', ...value.toMap()};
}

final class const DeliveryRuleResponseConditionsUnionAsDeliveryRuleHttpVersionConditionResponse(
  final DeliveryRuleHttpVersionConditionResponse value,
) extends DeliveryRuleResponseConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'HttpVersion', ...value.toMap()};
}

final class const DeliveryRuleResponseConditionsUnionAsDeliveryRuleIsDeviceConditionResponse(
  final DeliveryRuleIsDeviceConditionResponse value,
) extends DeliveryRuleResponseConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'IsDevice', ...value.toMap()};
}

final class const DeliveryRuleResponseConditionsUnionAsDeliveryRulePostArgsConditionResponse(
  final DeliveryRulePostArgsConditionResponse value,
) extends DeliveryRuleResponseConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'PostArgs', ...value.toMap()};
}

final class const DeliveryRuleResponseConditionsUnionAsDeliveryRuleQueryStringConditionResponse(
  final DeliveryRuleQueryStringConditionResponse value,
) extends DeliveryRuleResponseConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'QueryString', ...value.toMap()};
}

final class const DeliveryRuleResponseConditionsUnionAsDeliveryRuleRemoteAddressConditionResponse(
  final DeliveryRuleRemoteAddressConditionResponse value,
) extends DeliveryRuleResponseConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'RemoteAddress', ...value.toMap()};
}

final class const DeliveryRuleResponseConditionsUnionAsDeliveryRuleRequestBodyConditionResponse(
  final DeliveryRuleRequestBodyConditionResponse value,
) extends DeliveryRuleResponseConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'RequestBody', ...value.toMap()};
}

final class const DeliveryRuleResponseConditionsUnionAsDeliveryRuleRequestHeaderConditionResponse(
  final DeliveryRuleRequestHeaderConditionResponse value,
) extends DeliveryRuleResponseConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'RequestHeader', ...value.toMap()};
}

final class const DeliveryRuleResponseConditionsUnionAsDeliveryRuleRequestMethodConditionResponse(
  final DeliveryRuleRequestMethodConditionResponse value,
) extends DeliveryRuleResponseConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'RequestMethod', ...value.toMap()};
}

final class const DeliveryRuleResponseConditionsUnionAsDeliveryRuleRequestSchemeConditionResponse(
  final DeliveryRuleRequestSchemeConditionResponse value,
) extends DeliveryRuleResponseConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'RequestScheme', ...value.toMap()};
}

final class const DeliveryRuleResponseConditionsUnionAsDeliveryRuleRequestUriConditionResponse(
  final DeliveryRuleRequestUriConditionResponse value,
) extends DeliveryRuleResponseConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'RequestUri', ...value.toMap()};
}

final class const DeliveryRuleResponseConditionsUnionAsDeliveryRuleServerPortConditionResponse(
  final DeliveryRuleServerPortConditionResponse value,
) extends DeliveryRuleResponseConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'ServerPort', ...value.toMap()};
}

final class const DeliveryRuleResponseConditionsUnionAsDeliveryRuleSocketAddrConditionResponse(
  final DeliveryRuleSocketAddrConditionResponse value,
) extends DeliveryRuleResponseConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'SocketAddr', ...value.toMap()};
}

final class const DeliveryRuleResponseConditionsUnionAsDeliveryRuleSslProtocolConditionResponse(
  final DeliveryRuleSslProtocolConditionResponse value,
) extends DeliveryRuleResponseConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'SslProtocol', ...value.toMap()};
}

final class const DeliveryRuleResponseConditionsUnionAsDeliveryRuleUrlFileExtensionConditionResponse(
  final DeliveryRuleUrlFileExtensionConditionResponse value,
) extends DeliveryRuleResponseConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'name': 'UrlFileExtension',
    ...value.toMap(),
  };
}

final class const DeliveryRuleResponseConditionsUnionAsDeliveryRuleUrlFileNameConditionResponse(
  final DeliveryRuleUrlFileNameConditionResponse value,
) extends DeliveryRuleResponseConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'UrlFileName', ...value.toMap()};
}

final class const DeliveryRuleResponseConditionsUnionAsDeliveryRuleUrlPathConditionResponse(
  final DeliveryRuleUrlPathConditionResponse value,
) extends DeliveryRuleResponseConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'UrlPath', ...value.toMap()};
}
