// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'endpoint_delivery_rule_cache_expiration_action.dart';
import 'endpoint_delivery_rule_cache_key_query_string_action.dart';
import 'endpoint_delivery_rule_cookies_condition.dart';
import 'endpoint_delivery_rule_device_condition.dart';
import 'endpoint_delivery_rule_http_version_condition.dart';
import 'endpoint_delivery_rule_modify_request_header_action.dart';
import 'endpoint_delivery_rule_modify_response_header_action.dart';
import 'endpoint_delivery_rule_post_arg_condition.dart';
import 'endpoint_delivery_rule_query_string_condition.dart';
import 'endpoint_delivery_rule_remote_address_condition.dart';
import 'endpoint_delivery_rule_request_body_condition.dart';
import 'endpoint_delivery_rule_request_header_condition.dart';
import 'endpoint_delivery_rule_request_method_condition.dart';
import 'endpoint_delivery_rule_request_scheme_condition.dart';
import 'endpoint_delivery_rule_request_uri_condition.dart';
import 'endpoint_delivery_rule_url_file_extension_condition.dart';
import 'endpoint_delivery_rule_url_file_name_condition.dart';
import 'endpoint_delivery_rule_url_path_condition.dart';
import 'endpoint_delivery_rule_url_redirect_action.dart';
import 'endpoint_delivery_rule_url_rewrite_action.dart';

class const EndpointDeliveryRule({
  /// A `cacheExpirationAction` block as defined above.
  final pulumi.Input<EndpointDeliveryRuleCacheExpirationAction?>?
  cacheExpirationAction,

  /// A `cacheKeyQueryStringAction` block as defined above.
  final pulumi.Input<EndpointDeliveryRuleCacheKeyQueryStringAction?>?
  cacheKeyQueryStringAction,

  /// A `cookiesCondition` block as defined above.
  final pulumi.Input<List<EndpointDeliveryRuleCookiesCondition>?>?
  cookiesConditions,

  /// A `deviceCondition` block as defined below.
  final pulumi.Input<EndpointDeliveryRuleDeviceCondition?>? deviceCondition,

  /// A `httpVersionCondition` block as defined below.
  final pulumi.Input<List<EndpointDeliveryRuleHttpVersionCondition>?>?
  httpVersionConditions,

  /// A `modifyRequestHeaderAction` block as defined below.
  final pulumi.Input<List<EndpointDeliveryRuleModifyRequestHeaderAction>?>?
  modifyRequestHeaderActions,

  /// A `modifyResponseHeaderAction` block as defined below.
  final pulumi.Input<List<EndpointDeliveryRuleModifyResponseHeaderAction>?>?
  modifyResponseHeaderActions,

  /// The Name which should be used for this Delivery Rule.
  required final pulumi.Input<String> name,

  /// The order used for this rule. The order values should be sequential and begin at `1`.
  required final pulumi.Input<int> order,

  /// A `postArgCondition` block as defined below.
  final pulumi.Input<List<EndpointDeliveryRulePostArgCondition>?>?
  postArgConditions,

  /// A `queryStringCondition` block as defined below.
  final pulumi.Input<List<EndpointDeliveryRuleQueryStringCondition>?>?
  queryStringConditions,

  /// A `remoteAddressCondition` block as defined below.
  final pulumi.Input<List<EndpointDeliveryRuleRemoteAddressCondition>?>?
  remoteAddressConditions,

  /// A `requestBodyCondition` block as defined below.
  final pulumi.Input<List<EndpointDeliveryRuleRequestBodyCondition>?>?
  requestBodyConditions,

  /// A `requestHeaderCondition` block as defined below.
  final pulumi.Input<List<EndpointDeliveryRuleRequestHeaderCondition>?>?
  requestHeaderConditions,

  /// A `requestMethodCondition` block as defined below.
  final pulumi.Input<EndpointDeliveryRuleRequestMethodCondition?>?
  requestMethodCondition,

  /// A `requestSchemeCondition` block as defined below.
  final pulumi.Input<EndpointDeliveryRuleRequestSchemeCondition?>?
  requestSchemeCondition,

  /// A `requestUriCondition` block as defined below.
  final pulumi.Input<List<EndpointDeliveryRuleRequestUriCondition>?>?
  requestUriConditions,

  /// A `urlFileExtensionCondition` block as defined below.
  final pulumi.Input<List<EndpointDeliveryRuleUrlFileExtensionCondition>?>?
  urlFileExtensionConditions,

  /// A `urlFileNameCondition` block as defined below.
  final pulumi.Input<List<EndpointDeliveryRuleUrlFileNameCondition>?>?
  urlFileNameConditions,

  /// A `urlPathCondition` block as defined below.
  final pulumi.Input<List<EndpointDeliveryRuleUrlPathCondition>?>?
  urlPathConditions,

  /// A `urlRedirectAction` block as defined below.
  final pulumi.Input<EndpointDeliveryRuleUrlRedirectAction?>? urlRedirectAction,

  /// A `urlRewriteAction` block as defined below.
  final pulumi.Input<EndpointDeliveryRuleUrlRewriteAction?>? urlRewriteAction,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cacheExpirationAction':
          ?pulumi.Input.mapOptionalInputValue<
            EndpointDeliveryRuleCacheExpirationAction,
            Map<String, dynamic>
          >(cacheExpirationAction, (value) => value.toMap()),
      'cacheKeyQueryStringAction':
          ?pulumi.Input.mapOptionalInputValue<
            EndpointDeliveryRuleCacheKeyQueryStringAction,
            Map<String, dynamic>
          >(cacheKeyQueryStringAction, (value) => value.toMap()),
      'cookiesConditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<EndpointDeliveryRuleCookiesCondition>,
            List<Map<String, dynamic>>
          >(
            cookiesConditions,
            (value) =>
                pulumi.Input.encodeList<
                  EndpointDeliveryRuleCookiesCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'deviceCondition':
          ?pulumi.Input.mapOptionalInputValue<
            EndpointDeliveryRuleDeviceCondition,
            Map<String, dynamic>
          >(deviceCondition, (value) => value.toMap()),
      'httpVersionConditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<EndpointDeliveryRuleHttpVersionCondition>,
            List<Map<String, dynamic>>
          >(
            httpVersionConditions,
            (value) =>
                pulumi.Input.encodeList<
                  EndpointDeliveryRuleHttpVersionCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'modifyRequestHeaderActions':
          ?pulumi.Input.mapOptionalInputValue<
            List<EndpointDeliveryRuleModifyRequestHeaderAction>,
            List<Map<String, dynamic>>
          >(
            modifyRequestHeaderActions,
            (value) =>
                pulumi.Input.encodeList<
                  EndpointDeliveryRuleModifyRequestHeaderAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'modifyResponseHeaderActions':
          ?pulumi.Input.mapOptionalInputValue<
            List<EndpointDeliveryRuleModifyResponseHeaderAction>,
            List<Map<String, dynamic>>
          >(
            modifyResponseHeaderActions,
            (value) =>
                pulumi.Input.encodeList<
                  EndpointDeliveryRuleModifyResponseHeaderAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'order': order,
      'postArgConditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<EndpointDeliveryRulePostArgCondition>,
            List<Map<String, dynamic>>
          >(
            postArgConditions,
            (value) =>
                pulumi.Input.encodeList<
                  EndpointDeliveryRulePostArgCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'queryStringConditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<EndpointDeliveryRuleQueryStringCondition>,
            List<Map<String, dynamic>>
          >(
            queryStringConditions,
            (value) =>
                pulumi.Input.encodeList<
                  EndpointDeliveryRuleQueryStringCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'remoteAddressConditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<EndpointDeliveryRuleRemoteAddressCondition>,
            List<Map<String, dynamic>>
          >(
            remoteAddressConditions,
            (value) =>
                pulumi.Input.encodeList<
                  EndpointDeliveryRuleRemoteAddressCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'requestBodyConditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<EndpointDeliveryRuleRequestBodyCondition>,
            List<Map<String, dynamic>>
          >(
            requestBodyConditions,
            (value) =>
                pulumi.Input.encodeList<
                  EndpointDeliveryRuleRequestBodyCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'requestHeaderConditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<EndpointDeliveryRuleRequestHeaderCondition>,
            List<Map<String, dynamic>>
          >(
            requestHeaderConditions,
            (value) =>
                pulumi.Input.encodeList<
                  EndpointDeliveryRuleRequestHeaderCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'requestMethodCondition':
          ?pulumi.Input.mapOptionalInputValue<
            EndpointDeliveryRuleRequestMethodCondition,
            Map<String, dynamic>
          >(requestMethodCondition, (value) => value.toMap()),
      'requestSchemeCondition':
          ?pulumi.Input.mapOptionalInputValue<
            EndpointDeliveryRuleRequestSchemeCondition,
            Map<String, dynamic>
          >(requestSchemeCondition, (value) => value.toMap()),
      'requestUriConditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<EndpointDeliveryRuleRequestUriCondition>,
            List<Map<String, dynamic>>
          >(
            requestUriConditions,
            (value) =>
                pulumi.Input.encodeList<
                  EndpointDeliveryRuleRequestUriCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'urlFileExtensionConditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<EndpointDeliveryRuleUrlFileExtensionCondition>,
            List<Map<String, dynamic>>
          >(
            urlFileExtensionConditions,
            (value) =>
                pulumi.Input.encodeList<
                  EndpointDeliveryRuleUrlFileExtensionCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'urlFileNameConditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<EndpointDeliveryRuleUrlFileNameCondition>,
            List<Map<String, dynamic>>
          >(
            urlFileNameConditions,
            (value) =>
                pulumi.Input.encodeList<
                  EndpointDeliveryRuleUrlFileNameCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'urlPathConditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<EndpointDeliveryRuleUrlPathCondition>,
            List<Map<String, dynamic>>
          >(
            urlPathConditions,
            (value) =>
                pulumi.Input.encodeList<
                  EndpointDeliveryRuleUrlPathCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'urlRedirectAction':
          ?pulumi.Input.mapOptionalInputValue<
            EndpointDeliveryRuleUrlRedirectAction,
            Map<String, dynamic>
          >(urlRedirectAction, (value) => value.toMap()),
      'urlRewriteAction':
          ?pulumi.Input.mapOptionalInputValue<
            EndpointDeliveryRuleUrlRewriteAction,
            Map<String, dynamic>
          >(urlRewriteAction, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cacheExpirationAction: pulumi.decodeOptionalObjectInput(
        map['cacheExpirationAction'],
        EndpointDeliveryRuleCacheExpirationAction.fromMap,
      ),
      cacheKeyQueryStringAction: pulumi.decodeOptionalObjectInput(
        map['cacheKeyQueryStringAction'],
        EndpointDeliveryRuleCacheKeyQueryStringAction.fromMap,
      ),
      cookiesConditions: pulumi.decodeOptionalInput(
        map['cookiesConditions'],
        (value) => pulumi.decodeObjectList(
          value,
          EndpointDeliveryRuleCookiesCondition.fromMap,
        ),
      ),
      deviceCondition: pulumi.decodeOptionalObjectInput(
        map['deviceCondition'],
        EndpointDeliveryRuleDeviceCondition.fromMap,
      ),
      httpVersionConditions: pulumi.decodeOptionalInput(
        map['httpVersionConditions'],
        (value) => pulumi.decodeObjectList(
          value,
          EndpointDeliveryRuleHttpVersionCondition.fromMap,
        ),
      ),
      modifyRequestHeaderActions: pulumi.decodeOptionalInput(
        map['modifyRequestHeaderActions'],
        (value) => pulumi.decodeObjectList(
          value,
          EndpointDeliveryRuleModifyRequestHeaderAction.fromMap,
        ),
      ),
      modifyResponseHeaderActions: pulumi.decodeOptionalInput(
        map['modifyResponseHeaderActions'],
        (value) => pulumi.decodeObjectList(
          value,
          EndpointDeliveryRuleModifyResponseHeaderAction.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      order: pulumi.decodeInput(map['order'], pulumi.decodeInt),
      postArgConditions: pulumi.decodeOptionalInput(
        map['postArgConditions'],
        (value) => pulumi.decodeObjectList(
          value,
          EndpointDeliveryRulePostArgCondition.fromMap,
        ),
      ),
      queryStringConditions: pulumi.decodeOptionalInput(
        map['queryStringConditions'],
        (value) => pulumi.decodeObjectList(
          value,
          EndpointDeliveryRuleQueryStringCondition.fromMap,
        ),
      ),
      remoteAddressConditions: pulumi.decodeOptionalInput(
        map['remoteAddressConditions'],
        (value) => pulumi.decodeObjectList(
          value,
          EndpointDeliveryRuleRemoteAddressCondition.fromMap,
        ),
      ),
      requestBodyConditions: pulumi.decodeOptionalInput(
        map['requestBodyConditions'],
        (value) => pulumi.decodeObjectList(
          value,
          EndpointDeliveryRuleRequestBodyCondition.fromMap,
        ),
      ),
      requestHeaderConditions: pulumi.decodeOptionalInput(
        map['requestHeaderConditions'],
        (value) => pulumi.decodeObjectList(
          value,
          EndpointDeliveryRuleRequestHeaderCondition.fromMap,
        ),
      ),
      requestMethodCondition: pulumi.decodeOptionalObjectInput(
        map['requestMethodCondition'],
        EndpointDeliveryRuleRequestMethodCondition.fromMap,
      ),
      requestSchemeCondition: pulumi.decodeOptionalObjectInput(
        map['requestSchemeCondition'],
        EndpointDeliveryRuleRequestSchemeCondition.fromMap,
      ),
      requestUriConditions: pulumi.decodeOptionalInput(
        map['requestUriConditions'],
        (value) => pulumi.decodeObjectList(
          value,
          EndpointDeliveryRuleRequestUriCondition.fromMap,
        ),
      ),
      urlFileExtensionConditions: pulumi.decodeOptionalInput(
        map['urlFileExtensionConditions'],
        (value) => pulumi.decodeObjectList(
          value,
          EndpointDeliveryRuleUrlFileExtensionCondition.fromMap,
        ),
      ),
      urlFileNameConditions: pulumi.decodeOptionalInput(
        map['urlFileNameConditions'],
        (value) => pulumi.decodeObjectList(
          value,
          EndpointDeliveryRuleUrlFileNameCondition.fromMap,
        ),
      ),
      urlPathConditions: pulumi.decodeOptionalInput(
        map['urlPathConditions'],
        (value) => pulumi.decodeObjectList(
          value,
          EndpointDeliveryRuleUrlPathCondition.fromMap,
        ),
      ),
      urlRedirectAction: pulumi.decodeOptionalObjectInput(
        map['urlRedirectAction'],
        EndpointDeliveryRuleUrlRedirectAction.fromMap,
      ),
      urlRewriteAction: pulumi.decodeOptionalObjectInput(
        map['urlRewriteAction'],
        EndpointDeliveryRuleUrlRewriteAction.fromMap,
      ),
    );
  }
}
