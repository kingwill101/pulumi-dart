// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'frontdoor_rule_actions_request_header_action.dart';
import 'frontdoor_rule_actions_response_header_action.dart';
import 'frontdoor_rule_actions_route_configuration_override_action.dart';
import 'frontdoor_rule_actions_url_redirect_action.dart';
import 'frontdoor_rule_actions_url_rewrite_action.dart';

class const FrontdoorRuleActions({
  /// A `requestHeaderAction` block as defined below.
  final pulumi.Input<List<FrontdoorRuleActionsRequestHeaderAction>?>?
  requestHeaderActions,

  /// A `responseHeaderAction` block as defined below.
  final pulumi.Input<List<FrontdoorRuleActionsResponseHeaderAction>?>?
  responseHeaderActions,

  /// A `routeConfigurationOverrideAction` block as defined below.
  final pulumi.Input<FrontdoorRuleActionsRouteConfigurationOverrideAction?>?
  routeConfigurationOverrideAction,

  /// A `urlRedirectAction` block as defined below. You may **not** have a `urlRedirectAction` **and** a `urlRewriteAction` defined in the same `actions` block.
  final pulumi.Input<FrontdoorRuleActionsUrlRedirectAction?>? urlRedirectAction,

  /// A `urlRewriteAction` block as defined below. You may **not** have a `urlRewriteAction` **and** a `urlRedirectAction` defined in the same `actions` block.
  final pulumi.Input<FrontdoorRuleActionsUrlRewriteAction?>? urlRewriteAction,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'requestHeaderActions':
          ?pulumi.Input.mapOptionalInputValue<
            List<FrontdoorRuleActionsRequestHeaderAction>,
            List<Map<String, dynamic>>
          >(
            requestHeaderActions,
            (value) =>
                pulumi.Input.encodeList<
                  FrontdoorRuleActionsRequestHeaderAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'responseHeaderActions':
          ?pulumi.Input.mapOptionalInputValue<
            List<FrontdoorRuleActionsResponseHeaderAction>,
            List<Map<String, dynamic>>
          >(
            responseHeaderActions,
            (value) =>
                pulumi.Input.encodeList<
                  FrontdoorRuleActionsResponseHeaderAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'routeConfigurationOverrideAction':
          ?pulumi.Input.mapOptionalInputValue<
            FrontdoorRuleActionsRouteConfigurationOverrideAction,
            Map<String, dynamic>
          >(routeConfigurationOverrideAction, (value) => value.toMap()),
      'urlRedirectAction':
          ?pulumi.Input.mapOptionalInputValue<
            FrontdoorRuleActionsUrlRedirectAction,
            Map<String, dynamic>
          >(urlRedirectAction, (value) => value.toMap()),
      'urlRewriteAction':
          ?pulumi.Input.mapOptionalInputValue<
            FrontdoorRuleActionsUrlRewriteAction,
            Map<String, dynamic>
          >(urlRewriteAction, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      requestHeaderActions: pulumi.decodeOptionalInput(
        map['requestHeaderActions'],
        (value) => pulumi.decodeObjectList(
          value,
          FrontdoorRuleActionsRequestHeaderAction.fromMap,
        ),
      ),
      responseHeaderActions: pulumi.decodeOptionalInput(
        map['responseHeaderActions'],
        (value) => pulumi.decodeObjectList(
          value,
          FrontdoorRuleActionsResponseHeaderAction.fromMap,
        ),
      ),
      routeConfigurationOverrideAction: pulumi.decodeOptionalObjectInput(
        map['routeConfigurationOverrideAction'],
        FrontdoorRuleActionsRouteConfigurationOverrideAction.fromMap,
      ),
      urlRedirectAction: pulumi.decodeOptionalObjectInput(
        map['urlRedirectAction'],
        FrontdoorRuleActionsUrlRedirectAction.fromMap,
      ),
      urlRewriteAction: pulumi.decodeOptionalObjectInput(
        map['urlRewriteAction'],
        FrontdoorRuleActionsUrlRewriteAction.fromMap,
      ),
    );
  }
}
