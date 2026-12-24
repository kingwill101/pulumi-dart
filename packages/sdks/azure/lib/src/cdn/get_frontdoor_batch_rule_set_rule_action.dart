// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_frontdoor_batch_rule_set_rule_action_modify_request_header.dart';
import 'get_frontdoor_batch_rule_set_rule_action_modify_response_header.dart';
import 'get_frontdoor_batch_rule_set_rule_action_route_configuration_override.dart';
import 'get_frontdoor_batch_rule_set_rule_action_url_redirect.dart';
import 'get_frontdoor_batch_rule_set_rule_action_url_rewrite.dart';

class const GetFrontdoorBatchRuleSetRuleAction({
  /// One or more `modifyRequestHeader` blocks as defined below.
  required final pulumi.Input<
    List<GetFrontdoorBatchRuleSetRuleActionModifyRequestHeader>
  >
  modifyRequestHeaders,

  /// One or more `modifyResponseHeader` blocks as defined below.
  required final pulumi.Input<
    List<GetFrontdoorBatchRuleSetRuleActionModifyResponseHeader>
  >
  modifyResponseHeaders,

  /// A `routeConfigurationOverride` block as defined below.
  required final pulumi.Input<
    List<GetFrontdoorBatchRuleSetRuleActionRouteConfigurationOverride>
  >
  routeConfigurationOverrides,

  /// A `urlRedirect` block as defined below.
  required final pulumi.Input<
    List<GetFrontdoorBatchRuleSetRuleActionUrlRedirect>
  >
  urlRedirects,

  /// A `urlRewrite` block as defined below.
  required final pulumi.Input<
    List<GetFrontdoorBatchRuleSetRuleActionUrlRewrite>
  >
  urlRewrites,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'modifyRequestHeaders':
          pulumi.Input.mapInputValue<
            List<GetFrontdoorBatchRuleSetRuleActionModifyRequestHeader>,
            List<Map<String, dynamic>>
          >(
            modifyRequestHeaders,
            (value) =>
                pulumi.Input.encodeList<
                  GetFrontdoorBatchRuleSetRuleActionModifyRequestHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'modifyResponseHeaders':
          pulumi.Input.mapInputValue<
            List<GetFrontdoorBatchRuleSetRuleActionModifyResponseHeader>,
            List<Map<String, dynamic>>
          >(
            modifyResponseHeaders,
            (value) =>
                pulumi.Input.encodeList<
                  GetFrontdoorBatchRuleSetRuleActionModifyResponseHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'routeConfigurationOverrides':
          pulumi.Input.mapInputValue<
            List<GetFrontdoorBatchRuleSetRuleActionRouteConfigurationOverride>,
            List<Map<String, dynamic>>
          >(
            routeConfigurationOverrides,
            (value) =>
                pulumi.Input.encodeList<
                  GetFrontdoorBatchRuleSetRuleActionRouteConfigurationOverride,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'urlRedirects':
          pulumi.Input.mapInputValue<
            List<GetFrontdoorBatchRuleSetRuleActionUrlRedirect>,
            List<Map<String, dynamic>>
          >(
            urlRedirects,
            (value) =>
                pulumi.Input.encodeList<
                  GetFrontdoorBatchRuleSetRuleActionUrlRedirect,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'urlRewrites':
          pulumi.Input.mapInputValue<
            List<GetFrontdoorBatchRuleSetRuleActionUrlRewrite>,
            List<Map<String, dynamic>>
          >(
            urlRewrites,
            (value) =>
                pulumi.Input.encodeList<
                  GetFrontdoorBatchRuleSetRuleActionUrlRewrite,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      modifyRequestHeaders: pulumi.decodeInput(
        map['modifyRequestHeaders'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFrontdoorBatchRuleSetRuleActionModifyRequestHeader.fromMap,
        ),
      ),
      modifyResponseHeaders: pulumi.decodeInput(
        map['modifyResponseHeaders'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFrontdoorBatchRuleSetRuleActionModifyResponseHeader.fromMap,
        ),
      ),
      routeConfigurationOverrides: pulumi.decodeInput(
        map['routeConfigurationOverrides'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFrontdoorBatchRuleSetRuleActionRouteConfigurationOverride.fromMap,
        ),
      ),
      urlRedirects: pulumi.decodeInput(
        map['urlRedirects'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFrontdoorBatchRuleSetRuleActionUrlRedirect.fromMap,
        ),
      ),
      urlRewrites: pulumi.decodeInput(
        map['urlRewrites'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFrontdoorBatchRuleSetRuleActionUrlRewrite.fromMap,
        ),
      ),
    );
  }
}
