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

/// A rule that specifies a set of actions and conditions
class const DeliveryRule({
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
  pulumi.Output<List<DeliveryRuleActionsUnion>> get actionsValue =>
      actions.toOutput().apply<List<DeliveryRuleActionsUnion>>(
        (items) => pulumi.decodeList<DeliveryRuleActionsUnion>(
          items,
          DeliveryRuleActionsUnion.fromValue,
        ),
      );

  /// Typed view of [conditions].
  pulumi.Output<List<DeliveryRuleConditionsUnion>?>? get conditionsValue =>
      conditions?.toOutput().apply<List<DeliveryRuleConditionsUnion>?>(
        (value) => pulumi.decodeOptional<List<DeliveryRuleConditionsUnion>>(
          value,
          (items) => pulumi.decodeList<DeliveryRuleConditionsUnion>(
            items,
            DeliveryRuleConditionsUnion.fromValue,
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
sealed class DeliveryRuleActionsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    DeliveryRuleActionsUnion item => item,
    DeliveryRuleCacheExpirationAction item =>
      DeliveryRuleActionsUnionAsDeliveryRuleCacheExpirationAction(item),
    DeliveryRuleCacheKeyQueryStringAction item =>
      DeliveryRuleActionsUnionAsDeliveryRuleCacheKeyQueryStringAction(item),
    DeliveryRuleRequestHeaderAction item =>
      DeliveryRuleActionsUnionAsDeliveryRuleRequestHeaderAction(item),
    DeliveryRuleResponseHeaderAction item =>
      DeliveryRuleActionsUnionAsDeliveryRuleResponseHeaderAction(item),
    OriginGroupOverrideAction item =>
      DeliveryRuleActionsUnionAsOriginGroupOverrideAction(item),
    DeliveryRuleRouteConfigurationOverrideAction item =>
      DeliveryRuleActionsUnionAsDeliveryRuleRouteConfigurationOverrideAction(
        item,
      ),
    UrlRedirectAction item => DeliveryRuleActionsUnionAsUrlRedirectAction(item),
    UrlRewriteAction item => DeliveryRuleActionsUnionAsUrlRewriteAction(item),
    UrlSigningAction item => DeliveryRuleActionsUnionAsUrlSigningAction(item),
    Map map => pulumi.decodeObject(map, DeliveryRuleActionsUnion.fromMap),
    _ => throw FormatException('Invalid DeliveryRuleActionsUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['name']) {
    'CacheExpiration' =>
      DeliveryRuleActionsUnionAsDeliveryRuleCacheExpirationAction(
        DeliveryRuleCacheExpirationAction.fromMap(map),
      ),
    'CacheKeyQueryString' =>
      DeliveryRuleActionsUnionAsDeliveryRuleCacheKeyQueryStringAction(
        DeliveryRuleCacheKeyQueryStringAction.fromMap(map),
      ),
    'ModifyRequestHeader' =>
      DeliveryRuleActionsUnionAsDeliveryRuleRequestHeaderAction(
        DeliveryRuleRequestHeaderAction.fromMap(map),
      ),
    'ModifyResponseHeader' =>
      DeliveryRuleActionsUnionAsDeliveryRuleResponseHeaderAction(
        DeliveryRuleResponseHeaderAction.fromMap(map),
      ),
    'OriginGroupOverride' =>
      DeliveryRuleActionsUnionAsOriginGroupOverrideAction(
        OriginGroupOverrideAction.fromMap(map),
      ),
    'RouteConfigurationOverride' =>
      DeliveryRuleActionsUnionAsDeliveryRuleRouteConfigurationOverrideAction(
        DeliveryRuleRouteConfigurationOverrideAction.fromMap(map),
      ),
    'UrlRedirect' => DeliveryRuleActionsUnionAsUrlRedirectAction(
      UrlRedirectAction.fromMap(map),
    ),
    'UrlRewrite' => DeliveryRuleActionsUnionAsUrlRewriteAction(
      UrlRewriteAction.fromMap(map),
    ),
    'UrlSigning' => DeliveryRuleActionsUnionAsUrlSigningAction(
      UrlSigningAction.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown DeliveryRuleActionsUnion discriminator',
    ),
  };
}

final class const DeliveryRuleActionsUnionAsDeliveryRuleCacheExpirationAction(
  final DeliveryRuleCacheExpirationAction value,
) extends DeliveryRuleActionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'CacheExpiration', ...value.toMap()};
}

final class const DeliveryRuleActionsUnionAsDeliveryRuleCacheKeyQueryStringAction(
  final DeliveryRuleCacheKeyQueryStringAction value,
) extends DeliveryRuleActionsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'name': 'CacheKeyQueryString',
    ...value.toMap(),
  };
}

final class const DeliveryRuleActionsUnionAsDeliveryRuleRequestHeaderAction(
  final DeliveryRuleRequestHeaderAction value,
) extends DeliveryRuleActionsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'name': 'ModifyRequestHeader',
    ...value.toMap(),
  };
}

final class const DeliveryRuleActionsUnionAsDeliveryRuleResponseHeaderAction(
  final DeliveryRuleResponseHeaderAction value,
) extends DeliveryRuleActionsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'name': 'ModifyResponseHeader',
    ...value.toMap(),
  };
}

final class const DeliveryRuleActionsUnionAsOriginGroupOverrideAction(
  final OriginGroupOverrideAction value,
) extends DeliveryRuleActionsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'name': 'OriginGroupOverride',
    ...value.toMap(),
  };
}

final class const DeliveryRuleActionsUnionAsDeliveryRuleRouteConfigurationOverrideAction(
  final DeliveryRuleRouteConfigurationOverrideAction value,
) extends DeliveryRuleActionsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'name': 'RouteConfigurationOverride',
    ...value.toMap(),
  };
}

final class const DeliveryRuleActionsUnionAsUrlRedirectAction(
  final UrlRedirectAction value,
) extends DeliveryRuleActionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'UrlRedirect', ...value.toMap()};
}

final class const DeliveryRuleActionsUnionAsUrlRewriteAction(
  final UrlRewriteAction value,
) extends DeliveryRuleActionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'UrlRewrite', ...value.toMap()};
}

final class const DeliveryRuleActionsUnionAsUrlSigningAction(
  final UrlSigningAction value,
) extends DeliveryRuleActionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'UrlSigning', ...value.toMap()};
}

/// Typed variants selected by the 'name' wire property.
sealed class DeliveryRuleConditionsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    DeliveryRuleConditionsUnion item => item,
    DeliveryRuleClientPortCondition item =>
      DeliveryRuleConditionsUnionAsDeliveryRuleClientPortCondition(item),
    DeliveryRuleCookiesCondition item =>
      DeliveryRuleConditionsUnionAsDeliveryRuleCookiesCondition(item),
    DeliveryRuleHostNameCondition item =>
      DeliveryRuleConditionsUnionAsDeliveryRuleHostNameCondition(item),
    DeliveryRuleHttpVersionCondition item =>
      DeliveryRuleConditionsUnionAsDeliveryRuleHttpVersionCondition(item),
    DeliveryRuleIsDeviceCondition item =>
      DeliveryRuleConditionsUnionAsDeliveryRuleIsDeviceCondition(item),
    DeliveryRulePostArgsCondition item =>
      DeliveryRuleConditionsUnionAsDeliveryRulePostArgsCondition(item),
    DeliveryRuleQueryStringCondition item =>
      DeliveryRuleConditionsUnionAsDeliveryRuleQueryStringCondition(item),
    DeliveryRuleRemoteAddressCondition item =>
      DeliveryRuleConditionsUnionAsDeliveryRuleRemoteAddressCondition(item),
    DeliveryRuleRequestBodyCondition item =>
      DeliveryRuleConditionsUnionAsDeliveryRuleRequestBodyCondition(item),
    DeliveryRuleRequestHeaderCondition item =>
      DeliveryRuleConditionsUnionAsDeliveryRuleRequestHeaderCondition(item),
    DeliveryRuleRequestMethodCondition item =>
      DeliveryRuleConditionsUnionAsDeliveryRuleRequestMethodCondition(item),
    DeliveryRuleRequestSchemeCondition item =>
      DeliveryRuleConditionsUnionAsDeliveryRuleRequestSchemeCondition(item),
    DeliveryRuleRequestUriCondition item =>
      DeliveryRuleConditionsUnionAsDeliveryRuleRequestUriCondition(item),
    DeliveryRuleServerPortCondition item =>
      DeliveryRuleConditionsUnionAsDeliveryRuleServerPortCondition(item),
    DeliveryRuleSocketAddrCondition item =>
      DeliveryRuleConditionsUnionAsDeliveryRuleSocketAddrCondition(item),
    DeliveryRuleSslProtocolCondition item =>
      DeliveryRuleConditionsUnionAsDeliveryRuleSslProtocolCondition(item),
    DeliveryRuleUrlFileExtensionCondition item =>
      DeliveryRuleConditionsUnionAsDeliveryRuleUrlFileExtensionCondition(item),
    DeliveryRuleUrlFileNameCondition item =>
      DeliveryRuleConditionsUnionAsDeliveryRuleUrlFileNameCondition(item),
    DeliveryRuleUrlPathCondition item =>
      DeliveryRuleConditionsUnionAsDeliveryRuleUrlPathCondition(item),
    Map map => pulumi.decodeObject(map, DeliveryRuleConditionsUnion.fromMap),
    _ => throw FormatException('Invalid DeliveryRuleConditionsUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['name']) {
    'ClientPort' =>
      DeliveryRuleConditionsUnionAsDeliveryRuleClientPortCondition(
        DeliveryRuleClientPortCondition.fromMap(map),
      ),
    'Cookies' => DeliveryRuleConditionsUnionAsDeliveryRuleCookiesCondition(
      DeliveryRuleCookiesCondition.fromMap(map),
    ),
    'HostName' => DeliveryRuleConditionsUnionAsDeliveryRuleHostNameCondition(
      DeliveryRuleHostNameCondition.fromMap(map),
    ),
    'HttpVersion' =>
      DeliveryRuleConditionsUnionAsDeliveryRuleHttpVersionCondition(
        DeliveryRuleHttpVersionCondition.fromMap(map),
      ),
    'IsDevice' => DeliveryRuleConditionsUnionAsDeliveryRuleIsDeviceCondition(
      DeliveryRuleIsDeviceCondition.fromMap(map),
    ),
    'PostArgs' => DeliveryRuleConditionsUnionAsDeliveryRulePostArgsCondition(
      DeliveryRulePostArgsCondition.fromMap(map),
    ),
    'QueryString' =>
      DeliveryRuleConditionsUnionAsDeliveryRuleQueryStringCondition(
        DeliveryRuleQueryStringCondition.fromMap(map),
      ),
    'RemoteAddress' =>
      DeliveryRuleConditionsUnionAsDeliveryRuleRemoteAddressCondition(
        DeliveryRuleRemoteAddressCondition.fromMap(map),
      ),
    'RequestBody' =>
      DeliveryRuleConditionsUnionAsDeliveryRuleRequestBodyCondition(
        DeliveryRuleRequestBodyCondition.fromMap(map),
      ),
    'RequestHeader' =>
      DeliveryRuleConditionsUnionAsDeliveryRuleRequestHeaderCondition(
        DeliveryRuleRequestHeaderCondition.fromMap(map),
      ),
    'RequestMethod' =>
      DeliveryRuleConditionsUnionAsDeliveryRuleRequestMethodCondition(
        DeliveryRuleRequestMethodCondition.fromMap(map),
      ),
    'RequestScheme' =>
      DeliveryRuleConditionsUnionAsDeliveryRuleRequestSchemeCondition(
        DeliveryRuleRequestSchemeCondition.fromMap(map),
      ),
    'RequestUri' =>
      DeliveryRuleConditionsUnionAsDeliveryRuleRequestUriCondition(
        DeliveryRuleRequestUriCondition.fromMap(map),
      ),
    'ServerPort' =>
      DeliveryRuleConditionsUnionAsDeliveryRuleServerPortCondition(
        DeliveryRuleServerPortCondition.fromMap(map),
      ),
    'SocketAddr' =>
      DeliveryRuleConditionsUnionAsDeliveryRuleSocketAddrCondition(
        DeliveryRuleSocketAddrCondition.fromMap(map),
      ),
    'SslProtocol' =>
      DeliveryRuleConditionsUnionAsDeliveryRuleSslProtocolCondition(
        DeliveryRuleSslProtocolCondition.fromMap(map),
      ),
    'UrlFileExtension' =>
      DeliveryRuleConditionsUnionAsDeliveryRuleUrlFileExtensionCondition(
        DeliveryRuleUrlFileExtensionCondition.fromMap(map),
      ),
    'UrlFileName' =>
      DeliveryRuleConditionsUnionAsDeliveryRuleUrlFileNameCondition(
        DeliveryRuleUrlFileNameCondition.fromMap(map),
      ),
    'UrlPath' => DeliveryRuleConditionsUnionAsDeliveryRuleUrlPathCondition(
      DeliveryRuleUrlPathCondition.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown DeliveryRuleConditionsUnion discriminator',
    ),
  };
}

final class const DeliveryRuleConditionsUnionAsDeliveryRuleClientPortCondition(
  final DeliveryRuleClientPortCondition value,
) extends DeliveryRuleConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'ClientPort', ...value.toMap()};
}

final class const DeliveryRuleConditionsUnionAsDeliveryRuleCookiesCondition(
  final DeliveryRuleCookiesCondition value,
) extends DeliveryRuleConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'Cookies', ...value.toMap()};
}

final class const DeliveryRuleConditionsUnionAsDeliveryRuleHostNameCondition(
  final DeliveryRuleHostNameCondition value,
) extends DeliveryRuleConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'HostName', ...value.toMap()};
}

final class const DeliveryRuleConditionsUnionAsDeliveryRuleHttpVersionCondition(
  final DeliveryRuleHttpVersionCondition value,
) extends DeliveryRuleConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'HttpVersion', ...value.toMap()};
}

final class const DeliveryRuleConditionsUnionAsDeliveryRuleIsDeviceCondition(
  final DeliveryRuleIsDeviceCondition value,
) extends DeliveryRuleConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'IsDevice', ...value.toMap()};
}

final class const DeliveryRuleConditionsUnionAsDeliveryRulePostArgsCondition(
  final DeliveryRulePostArgsCondition value,
) extends DeliveryRuleConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'PostArgs', ...value.toMap()};
}

final class const DeliveryRuleConditionsUnionAsDeliveryRuleQueryStringCondition(
  final DeliveryRuleQueryStringCondition value,
) extends DeliveryRuleConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'QueryString', ...value.toMap()};
}

final class const DeliveryRuleConditionsUnionAsDeliveryRuleRemoteAddressCondition(
  final DeliveryRuleRemoteAddressCondition value,
) extends DeliveryRuleConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'RemoteAddress', ...value.toMap()};
}

final class const DeliveryRuleConditionsUnionAsDeliveryRuleRequestBodyCondition(
  final DeliveryRuleRequestBodyCondition value,
) extends DeliveryRuleConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'RequestBody', ...value.toMap()};
}

final class const DeliveryRuleConditionsUnionAsDeliveryRuleRequestHeaderCondition(
  final DeliveryRuleRequestHeaderCondition value,
) extends DeliveryRuleConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'RequestHeader', ...value.toMap()};
}

final class const DeliveryRuleConditionsUnionAsDeliveryRuleRequestMethodCondition(
  final DeliveryRuleRequestMethodCondition value,
) extends DeliveryRuleConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'RequestMethod', ...value.toMap()};
}

final class const DeliveryRuleConditionsUnionAsDeliveryRuleRequestSchemeCondition(
  final DeliveryRuleRequestSchemeCondition value,
) extends DeliveryRuleConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'RequestScheme', ...value.toMap()};
}

final class const DeliveryRuleConditionsUnionAsDeliveryRuleRequestUriCondition(
  final DeliveryRuleRequestUriCondition value,
) extends DeliveryRuleConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'RequestUri', ...value.toMap()};
}

final class const DeliveryRuleConditionsUnionAsDeliveryRuleServerPortCondition(
  final DeliveryRuleServerPortCondition value,
) extends DeliveryRuleConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'ServerPort', ...value.toMap()};
}

final class const DeliveryRuleConditionsUnionAsDeliveryRuleSocketAddrCondition(
  final DeliveryRuleSocketAddrCondition value,
) extends DeliveryRuleConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'SocketAddr', ...value.toMap()};
}

final class const DeliveryRuleConditionsUnionAsDeliveryRuleSslProtocolCondition(
  final DeliveryRuleSslProtocolCondition value,
) extends DeliveryRuleConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'SslProtocol', ...value.toMap()};
}

final class const DeliveryRuleConditionsUnionAsDeliveryRuleUrlFileExtensionCondition(
  final DeliveryRuleUrlFileExtensionCondition value,
) extends DeliveryRuleConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'name': 'UrlFileExtension',
    ...value.toMap(),
  };
}

final class const DeliveryRuleConditionsUnionAsDeliveryRuleUrlFileNameCondition(
  final DeliveryRuleUrlFileNameCondition value,
) extends DeliveryRuleConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'UrlFileName', ...value.toMap()};
}

final class const DeliveryRuleConditionsUnionAsDeliveryRuleUrlPathCondition(
  final DeliveryRuleUrlPathCondition value,
) extends DeliveryRuleConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {'name': 'UrlPath', ...value.toMap()};
}
