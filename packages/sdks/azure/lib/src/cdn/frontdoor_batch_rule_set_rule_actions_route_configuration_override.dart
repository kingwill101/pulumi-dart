// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'frontdoor_batch_rule_set_rule_actions_route_configuration_override_caching.dart';
import 'frontdoor_batch_rule_set_rule_actions_route_configuration_override_origin_group.dart';

class const FrontdoorBatchRuleSetRuleActionsRouteConfigurationOverride({
  /// A `caching` block as defined below.
  required final pulumi.Input<
    FrontdoorBatchRuleSetRuleActionsRouteConfigurationOverrideCaching
  >
  caching,

  /// An `originGroup` block as defined below.
  final pulumi.Input<
    FrontdoorBatchRuleSetRuleActionsRouteConfigurationOverrideOriginGroup?
  >?
  originGroup,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caching':
          pulumi.Input.mapInputValue<
            FrontdoorBatchRuleSetRuleActionsRouteConfigurationOverrideCaching,
            Map<String, dynamic>
          >(caching, (value) => value.toMap()),
      'originGroup':
          ?pulumi.Input.mapOptionalInputValue<
            FrontdoorBatchRuleSetRuleActionsRouteConfigurationOverrideOriginGroup,
            Map<String, dynamic>
          >(originGroup, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caching: pulumi.decodeObjectInput(
        map['caching'],
        FrontdoorBatchRuleSetRuleActionsRouteConfigurationOverrideCaching
            .fromMap,
      ),
      originGroup: pulumi.decodeOptionalObjectInput(
        map['originGroup'],
        FrontdoorBatchRuleSetRuleActionsRouteConfigurationOverrideOriginGroup
            .fromMap,
      ),
    );
  }
}
