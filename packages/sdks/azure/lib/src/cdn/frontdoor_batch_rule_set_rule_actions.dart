// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'frontdoor_batch_rule_set_rule_actions_modify_request_header.dart';
import 'frontdoor_batch_rule_set_rule_actions_modify_response_header.dart';
import 'frontdoor_batch_rule_set_rule_actions_route_configuration_override.dart';
import 'frontdoor_batch_rule_set_rule_actions_url_redirect.dart';
import 'frontdoor_batch_rule_set_rule_actions_url_rewrite.dart';

class const FrontdoorBatchRuleSetRuleActions({
  /// One or more `modifyRequestHeader` blocks as defined below.
  final pulumi.Input<
    List<FrontdoorBatchRuleSetRuleActionsModifyRequestHeader>?
  >?
  modifyRequestHeaders,

  /// One or more `modifyResponseHeader` blocks as defined below.
  final pulumi.Input<
    List<FrontdoorBatchRuleSetRuleActionsModifyResponseHeader>?
  >?
  modifyResponseHeaders,

  /// A `routeConfigurationOverride` block as defined below.
  ///
  /// &gt; **Note:** `routeConfigurationOverride` conflicts with `urlRedirect`.
  final pulumi.Input<
    FrontdoorBatchRuleSetRuleActionsRouteConfigurationOverride?
  >?
  routeConfigurationOverride,

  /// A `urlRedirect` block as defined below.
  final pulumi.Input<FrontdoorBatchRuleSetRuleActionsUrlRedirect?>? urlRedirect,

  /// A `urlRewrite` block as defined below.
  ///
  /// &gt; **Note:** `urlRewrite` conflicts with `urlRedirect` and vice-versa.
  final pulumi.Input<FrontdoorBatchRuleSetRuleActionsUrlRewrite?>? urlRewrite,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'modifyRequestHeaders':
          ?pulumi.Input.mapOptionalInputValue<
            List<FrontdoorBatchRuleSetRuleActionsModifyRequestHeader>,
            List<Map<String, dynamic>>
          >(
            modifyRequestHeaders,
            (value) =>
                pulumi.Input.encodeList<
                  FrontdoorBatchRuleSetRuleActionsModifyRequestHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'modifyResponseHeaders':
          ?pulumi.Input.mapOptionalInputValue<
            List<FrontdoorBatchRuleSetRuleActionsModifyResponseHeader>,
            List<Map<String, dynamic>>
          >(
            modifyResponseHeaders,
            (value) =>
                pulumi.Input.encodeList<
                  FrontdoorBatchRuleSetRuleActionsModifyResponseHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'routeConfigurationOverride':
          ?pulumi.Input.mapOptionalInputValue<
            FrontdoorBatchRuleSetRuleActionsRouteConfigurationOverride,
            Map<String, dynamic>
          >(routeConfigurationOverride, (value) => value.toMap()),
      'urlRedirect':
          ?pulumi.Input.mapOptionalInputValue<
            FrontdoorBatchRuleSetRuleActionsUrlRedirect,
            Map<String, dynamic>
          >(urlRedirect, (value) => value.toMap()),
      'urlRewrite':
          ?pulumi.Input.mapOptionalInputValue<
            FrontdoorBatchRuleSetRuleActionsUrlRewrite,
            Map<String, dynamic>
          >(urlRewrite, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      modifyRequestHeaders: pulumi.decodeOptionalInput(
        map['modifyRequestHeaders'],
        (value) => pulumi.decodeObjectList(
          value,
          FrontdoorBatchRuleSetRuleActionsModifyRequestHeader.fromMap,
        ),
      ),
      modifyResponseHeaders: pulumi.decodeOptionalInput(
        map['modifyResponseHeaders'],
        (value) => pulumi.decodeObjectList(
          value,
          FrontdoorBatchRuleSetRuleActionsModifyResponseHeader.fromMap,
        ),
      ),
      routeConfigurationOverride: pulumi.decodeOptionalObjectInput(
        map['routeConfigurationOverride'],
        FrontdoorBatchRuleSetRuleActionsRouteConfigurationOverride.fromMap,
      ),
      urlRedirect: pulumi.decodeOptionalObjectInput(
        map['urlRedirect'],
        FrontdoorBatchRuleSetRuleActionsUrlRedirect.fromMap,
      ),
      urlRewrite: pulumi.decodeOptionalObjectInput(
        map['urlRewrite'],
        FrontdoorBatchRuleSetRuleActionsUrlRewrite.fromMap,
      ),
    );
  }
}
