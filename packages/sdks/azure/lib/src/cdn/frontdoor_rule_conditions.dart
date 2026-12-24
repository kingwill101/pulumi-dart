// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'frontdoor_rule_conditions_client_port_condition.dart';
import 'frontdoor_rule_conditions_cookies_condition.dart';
import 'frontdoor_rule_conditions_host_name_condition.dart';
import 'frontdoor_rule_conditions_http_version_condition.dart';
import 'frontdoor_rule_conditions_is_device_condition.dart';
import 'frontdoor_rule_conditions_post_args_condition.dart';
import 'frontdoor_rule_conditions_query_string_condition.dart';
import 'frontdoor_rule_conditions_remote_address_condition.dart';
import 'frontdoor_rule_conditions_request_body_condition.dart';
import 'frontdoor_rule_conditions_request_header_condition.dart';
import 'frontdoor_rule_conditions_request_method_condition.dart';
import 'frontdoor_rule_conditions_request_scheme_condition.dart';
import 'frontdoor_rule_conditions_request_uri_condition.dart';
import 'frontdoor_rule_conditions_server_port_condition.dart';
import 'frontdoor_rule_conditions_socket_address_condition.dart';
import 'frontdoor_rule_conditions_ssl_protocol_condition.dart';
import 'frontdoor_rule_conditions_url_file_extension_condition.dart';
import 'frontdoor_rule_conditions_url_filename_condition.dart';
import 'frontdoor_rule_conditions_url_path_condition.dart';

class const FrontdoorRuleConditions({
  /// A `clientPortCondition` block as defined below.
  final pulumi.Input<List<FrontdoorRuleConditionsClientPortCondition>?>?
  clientPortConditions,

  /// A `cookiesCondition` block as defined below.
  final pulumi.Input<List<FrontdoorRuleConditionsCookiesCondition>?>?
  cookiesConditions,

  /// A `hostNameCondition` block as defined below.
  final pulumi.Input<List<FrontdoorRuleConditionsHostNameCondition>?>?
  hostNameConditions,

  /// A `httpVersionCondition` block as defined below.
  final pulumi.Input<List<FrontdoorRuleConditionsHttpVersionCondition>?>?
  httpVersionConditions,

  /// A `isDeviceCondition` block as defined below.
  final pulumi.Input<List<FrontdoorRuleConditionsIsDeviceCondition>?>?
  isDeviceConditions,

  /// A `postArgsCondition` block as defined below.
  final pulumi.Input<List<FrontdoorRuleConditionsPostArgsCondition>?>?
  postArgsConditions,

  /// A `queryStringCondition` block as defined below.
  final pulumi.Input<List<FrontdoorRuleConditionsQueryStringCondition>?>?
  queryStringConditions,

  /// A `remoteAddressCondition` block as defined below.
  final pulumi.Input<List<FrontdoorRuleConditionsRemoteAddressCondition>?>?
  remoteAddressConditions,

  /// A `requestBodyCondition` block as defined below.
  final pulumi.Input<List<FrontdoorRuleConditionsRequestBodyCondition>?>?
  requestBodyConditions,

  /// A `requestHeaderCondition` block as defined below.
  final pulumi.Input<List<FrontdoorRuleConditionsRequestHeaderCondition>?>?
  requestHeaderConditions,

  /// A `requestMethodCondition` block as defined below.
  final pulumi.Input<List<FrontdoorRuleConditionsRequestMethodCondition>?>?
  requestMethodConditions,

  /// A `requestSchemeCondition` block as defined below.
  final pulumi.Input<List<FrontdoorRuleConditionsRequestSchemeCondition>?>?
  requestSchemeConditions,

  /// A `requestUriCondition` block as defined below.
  final pulumi.Input<List<FrontdoorRuleConditionsRequestUriCondition>?>?
  requestUriConditions,

  /// A `serverPortCondition` block as defined below.
  final pulumi.Input<List<FrontdoorRuleConditionsServerPortCondition>?>?
  serverPortConditions,

  /// A `socketAddressCondition` block as defined below.
  final pulumi.Input<List<FrontdoorRuleConditionsSocketAddressCondition>?>?
  socketAddressConditions,

  /// A `sslProtocolCondition` block as defined below.
  final pulumi.Input<List<FrontdoorRuleConditionsSslProtocolCondition>?>?
  sslProtocolConditions,

  /// A `urlFileExtensionCondition` block as defined below.
  final pulumi.Input<List<FrontdoorRuleConditionsUrlFileExtensionCondition>?>?
  urlFileExtensionConditions,

  /// A `urlFilenameCondition` block as defined below.
  final pulumi.Input<List<FrontdoorRuleConditionsUrlFilenameCondition>?>?
  urlFilenameConditions,

  /// A `urlPathCondition` block as defined below.
  final pulumi.Input<List<FrontdoorRuleConditionsUrlPathCondition>?>?
  urlPathConditions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientPortConditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<FrontdoorRuleConditionsClientPortCondition>,
            List<Map<String, dynamic>>
          >(
            clientPortConditions,
            (value) =>
                pulumi.Input.encodeList<
                  FrontdoorRuleConditionsClientPortCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'cookiesConditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<FrontdoorRuleConditionsCookiesCondition>,
            List<Map<String, dynamic>>
          >(
            cookiesConditions,
            (value) =>
                pulumi.Input.encodeList<
                  FrontdoorRuleConditionsCookiesCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'hostNameConditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<FrontdoorRuleConditionsHostNameCondition>,
            List<Map<String, dynamic>>
          >(
            hostNameConditions,
            (value) =>
                pulumi.Input.encodeList<
                  FrontdoorRuleConditionsHostNameCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'httpVersionConditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<FrontdoorRuleConditionsHttpVersionCondition>,
            List<Map<String, dynamic>>
          >(
            httpVersionConditions,
            (value) =>
                pulumi.Input.encodeList<
                  FrontdoorRuleConditionsHttpVersionCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'isDeviceConditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<FrontdoorRuleConditionsIsDeviceCondition>,
            List<Map<String, dynamic>>
          >(
            isDeviceConditions,
            (value) =>
                pulumi.Input.encodeList<
                  FrontdoorRuleConditionsIsDeviceCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'postArgsConditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<FrontdoorRuleConditionsPostArgsCondition>,
            List<Map<String, dynamic>>
          >(
            postArgsConditions,
            (value) =>
                pulumi.Input.encodeList<
                  FrontdoorRuleConditionsPostArgsCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'queryStringConditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<FrontdoorRuleConditionsQueryStringCondition>,
            List<Map<String, dynamic>>
          >(
            queryStringConditions,
            (value) =>
                pulumi.Input.encodeList<
                  FrontdoorRuleConditionsQueryStringCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'remoteAddressConditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<FrontdoorRuleConditionsRemoteAddressCondition>,
            List<Map<String, dynamic>>
          >(
            remoteAddressConditions,
            (value) =>
                pulumi.Input.encodeList<
                  FrontdoorRuleConditionsRemoteAddressCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'requestBodyConditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<FrontdoorRuleConditionsRequestBodyCondition>,
            List<Map<String, dynamic>>
          >(
            requestBodyConditions,
            (value) =>
                pulumi.Input.encodeList<
                  FrontdoorRuleConditionsRequestBodyCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'requestHeaderConditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<FrontdoorRuleConditionsRequestHeaderCondition>,
            List<Map<String, dynamic>>
          >(
            requestHeaderConditions,
            (value) =>
                pulumi.Input.encodeList<
                  FrontdoorRuleConditionsRequestHeaderCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'requestMethodConditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<FrontdoorRuleConditionsRequestMethodCondition>,
            List<Map<String, dynamic>>
          >(
            requestMethodConditions,
            (value) =>
                pulumi.Input.encodeList<
                  FrontdoorRuleConditionsRequestMethodCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'requestSchemeConditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<FrontdoorRuleConditionsRequestSchemeCondition>,
            List<Map<String, dynamic>>
          >(
            requestSchemeConditions,
            (value) =>
                pulumi.Input.encodeList<
                  FrontdoorRuleConditionsRequestSchemeCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'requestUriConditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<FrontdoorRuleConditionsRequestUriCondition>,
            List<Map<String, dynamic>>
          >(
            requestUriConditions,
            (value) =>
                pulumi.Input.encodeList<
                  FrontdoorRuleConditionsRequestUriCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'serverPortConditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<FrontdoorRuleConditionsServerPortCondition>,
            List<Map<String, dynamic>>
          >(
            serverPortConditions,
            (value) =>
                pulumi.Input.encodeList<
                  FrontdoorRuleConditionsServerPortCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'socketAddressConditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<FrontdoorRuleConditionsSocketAddressCondition>,
            List<Map<String, dynamic>>
          >(
            socketAddressConditions,
            (value) =>
                pulumi.Input.encodeList<
                  FrontdoorRuleConditionsSocketAddressCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sslProtocolConditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<FrontdoorRuleConditionsSslProtocolCondition>,
            List<Map<String, dynamic>>
          >(
            sslProtocolConditions,
            (value) =>
                pulumi.Input.encodeList<
                  FrontdoorRuleConditionsSslProtocolCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'urlFileExtensionConditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<FrontdoorRuleConditionsUrlFileExtensionCondition>,
            List<Map<String, dynamic>>
          >(
            urlFileExtensionConditions,
            (value) =>
                pulumi.Input.encodeList<
                  FrontdoorRuleConditionsUrlFileExtensionCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'urlFilenameConditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<FrontdoorRuleConditionsUrlFilenameCondition>,
            List<Map<String, dynamic>>
          >(
            urlFilenameConditions,
            (value) =>
                pulumi.Input.encodeList<
                  FrontdoorRuleConditionsUrlFilenameCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'urlPathConditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<FrontdoorRuleConditionsUrlPathCondition>,
            List<Map<String, dynamic>>
          >(
            urlPathConditions,
            (value) =>
                pulumi.Input.encodeList<
                  FrontdoorRuleConditionsUrlPathCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientPortConditions: pulumi.decodeOptionalInput(
        map['clientPortConditions'],
        (value) => pulumi.decodeObjectList(
          value,
          FrontdoorRuleConditionsClientPortCondition.fromMap,
        ),
      ),
      cookiesConditions: pulumi.decodeOptionalInput(
        map['cookiesConditions'],
        (value) => pulumi.decodeObjectList(
          value,
          FrontdoorRuleConditionsCookiesCondition.fromMap,
        ),
      ),
      hostNameConditions: pulumi.decodeOptionalInput(
        map['hostNameConditions'],
        (value) => pulumi.decodeObjectList(
          value,
          FrontdoorRuleConditionsHostNameCondition.fromMap,
        ),
      ),
      httpVersionConditions: pulumi.decodeOptionalInput(
        map['httpVersionConditions'],
        (value) => pulumi.decodeObjectList(
          value,
          FrontdoorRuleConditionsHttpVersionCondition.fromMap,
        ),
      ),
      isDeviceConditions: pulumi.decodeOptionalInput(
        map['isDeviceConditions'],
        (value) => pulumi.decodeObjectList(
          value,
          FrontdoorRuleConditionsIsDeviceCondition.fromMap,
        ),
      ),
      postArgsConditions: pulumi.decodeOptionalInput(
        map['postArgsConditions'],
        (value) => pulumi.decodeObjectList(
          value,
          FrontdoorRuleConditionsPostArgsCondition.fromMap,
        ),
      ),
      queryStringConditions: pulumi.decodeOptionalInput(
        map['queryStringConditions'],
        (value) => pulumi.decodeObjectList(
          value,
          FrontdoorRuleConditionsQueryStringCondition.fromMap,
        ),
      ),
      remoteAddressConditions: pulumi.decodeOptionalInput(
        map['remoteAddressConditions'],
        (value) => pulumi.decodeObjectList(
          value,
          FrontdoorRuleConditionsRemoteAddressCondition.fromMap,
        ),
      ),
      requestBodyConditions: pulumi.decodeOptionalInput(
        map['requestBodyConditions'],
        (value) => pulumi.decodeObjectList(
          value,
          FrontdoorRuleConditionsRequestBodyCondition.fromMap,
        ),
      ),
      requestHeaderConditions: pulumi.decodeOptionalInput(
        map['requestHeaderConditions'],
        (value) => pulumi.decodeObjectList(
          value,
          FrontdoorRuleConditionsRequestHeaderCondition.fromMap,
        ),
      ),
      requestMethodConditions: pulumi.decodeOptionalInput(
        map['requestMethodConditions'],
        (value) => pulumi.decodeObjectList(
          value,
          FrontdoorRuleConditionsRequestMethodCondition.fromMap,
        ),
      ),
      requestSchemeConditions: pulumi.decodeOptionalInput(
        map['requestSchemeConditions'],
        (value) => pulumi.decodeObjectList(
          value,
          FrontdoorRuleConditionsRequestSchemeCondition.fromMap,
        ),
      ),
      requestUriConditions: pulumi.decodeOptionalInput(
        map['requestUriConditions'],
        (value) => pulumi.decodeObjectList(
          value,
          FrontdoorRuleConditionsRequestUriCondition.fromMap,
        ),
      ),
      serverPortConditions: pulumi.decodeOptionalInput(
        map['serverPortConditions'],
        (value) => pulumi.decodeObjectList(
          value,
          FrontdoorRuleConditionsServerPortCondition.fromMap,
        ),
      ),
      socketAddressConditions: pulumi.decodeOptionalInput(
        map['socketAddressConditions'],
        (value) => pulumi.decodeObjectList(
          value,
          FrontdoorRuleConditionsSocketAddressCondition.fromMap,
        ),
      ),
      sslProtocolConditions: pulumi.decodeOptionalInput(
        map['sslProtocolConditions'],
        (value) => pulumi.decodeObjectList(
          value,
          FrontdoorRuleConditionsSslProtocolCondition.fromMap,
        ),
      ),
      urlFileExtensionConditions: pulumi.decodeOptionalInput(
        map['urlFileExtensionConditions'],
        (value) => pulumi.decodeObjectList(
          value,
          FrontdoorRuleConditionsUrlFileExtensionCondition.fromMap,
        ),
      ),
      urlFilenameConditions: pulumi.decodeOptionalInput(
        map['urlFilenameConditions'],
        (value) => pulumi.decodeObjectList(
          value,
          FrontdoorRuleConditionsUrlFilenameCondition.fromMap,
        ),
      ),
      urlPathConditions: pulumi.decodeOptionalInput(
        map['urlPathConditions'],
        (value) => pulumi.decodeObjectList(
          value,
          FrontdoorRuleConditionsUrlPathCondition.fromMap,
        ),
      ),
    );
  }
}
