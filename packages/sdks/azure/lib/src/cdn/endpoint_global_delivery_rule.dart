// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'endpoint_global_delivery_rule_cache_expiration_action.dart';
import 'endpoint_global_delivery_rule_cache_key_query_string_action.dart';
import 'endpoint_global_delivery_rule_modify_request_header_action.dart';
import 'endpoint_global_delivery_rule_modify_response_header_action.dart';
import 'endpoint_global_delivery_rule_url_redirect_action.dart';
import 'endpoint_global_delivery_rule_url_rewrite_action.dart';

class const EndpointGlobalDeliveryRule({
  /// A `cacheExpirationAction` block as defined above.
  final pulumi.Input<EndpointGlobalDeliveryRuleCacheExpirationAction?>?
  cacheExpirationAction,

  /// A `cacheKeyQueryStringAction` block as defined above.
  final pulumi.Input<EndpointGlobalDeliveryRuleCacheKeyQueryStringAction?>?
  cacheKeyQueryStringAction,

  /// A `modifyRequestHeaderAction` block as defined below.
  final pulumi.Input<
    List<EndpointGlobalDeliveryRuleModifyRequestHeaderAction>?
  >?
  modifyRequestHeaderActions,

  /// A `modifyResponseHeaderAction` block as defined below.
  final pulumi.Input<
    List<EndpointGlobalDeliveryRuleModifyResponseHeaderAction>?
  >?
  modifyResponseHeaderActions,

  /// A `urlRedirectAction` block as defined below.
  final pulumi.Input<EndpointGlobalDeliveryRuleUrlRedirectAction?>?
  urlRedirectAction,

  /// A `urlRewriteAction` block as defined below.
  final pulumi.Input<EndpointGlobalDeliveryRuleUrlRewriteAction?>?
  urlRewriteAction,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cacheExpirationAction':
          ?pulumi.Input.mapOptionalInputValue<
            EndpointGlobalDeliveryRuleCacheExpirationAction,
            Map<String, dynamic>
          >(cacheExpirationAction, (value) => value.toMap()),
      'cacheKeyQueryStringAction':
          ?pulumi.Input.mapOptionalInputValue<
            EndpointGlobalDeliveryRuleCacheKeyQueryStringAction,
            Map<String, dynamic>
          >(cacheKeyQueryStringAction, (value) => value.toMap()),
      'modifyRequestHeaderActions':
          ?pulumi.Input.mapOptionalInputValue<
            List<EndpointGlobalDeliveryRuleModifyRequestHeaderAction>,
            List<Map<String, dynamic>>
          >(
            modifyRequestHeaderActions,
            (value) =>
                pulumi.Input.encodeList<
                  EndpointGlobalDeliveryRuleModifyRequestHeaderAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'modifyResponseHeaderActions':
          ?pulumi.Input.mapOptionalInputValue<
            List<EndpointGlobalDeliveryRuleModifyResponseHeaderAction>,
            List<Map<String, dynamic>>
          >(
            modifyResponseHeaderActions,
            (value) =>
                pulumi.Input.encodeList<
                  EndpointGlobalDeliveryRuleModifyResponseHeaderAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'urlRedirectAction':
          ?pulumi.Input.mapOptionalInputValue<
            EndpointGlobalDeliveryRuleUrlRedirectAction,
            Map<String, dynamic>
          >(urlRedirectAction, (value) => value.toMap()),
      'urlRewriteAction':
          ?pulumi.Input.mapOptionalInputValue<
            EndpointGlobalDeliveryRuleUrlRewriteAction,
            Map<String, dynamic>
          >(urlRewriteAction, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cacheExpirationAction: pulumi.decodeOptionalObjectInput(
        map['cacheExpirationAction'],
        EndpointGlobalDeliveryRuleCacheExpirationAction.fromMap,
      ),
      cacheKeyQueryStringAction: pulumi.decodeOptionalObjectInput(
        map['cacheKeyQueryStringAction'],
        EndpointGlobalDeliveryRuleCacheKeyQueryStringAction.fromMap,
      ),
      modifyRequestHeaderActions: pulumi.decodeOptionalInput(
        map['modifyRequestHeaderActions'],
        (value) => pulumi.decodeObjectList(
          value,
          EndpointGlobalDeliveryRuleModifyRequestHeaderAction.fromMap,
        ),
      ),
      modifyResponseHeaderActions: pulumi.decodeOptionalInput(
        map['modifyResponseHeaderActions'],
        (value) => pulumi.decodeObjectList(
          value,
          EndpointGlobalDeliveryRuleModifyResponseHeaderAction.fromMap,
        ),
      ),
      urlRedirectAction: pulumi.decodeOptionalObjectInput(
        map['urlRedirectAction'],
        EndpointGlobalDeliveryRuleUrlRedirectAction.fromMap,
      ),
      urlRewriteAction: pulumi.decodeOptionalObjectInput(
        map['urlRewriteAction'],
        EndpointGlobalDeliveryRuleUrlRewriteAction.fromMap,
      ),
    );
  }
}
