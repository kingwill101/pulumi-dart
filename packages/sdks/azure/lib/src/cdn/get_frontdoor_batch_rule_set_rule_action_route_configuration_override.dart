// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_frontdoor_batch_rule_set_rule_action_route_configuration_override_caching.dart';
import 'get_frontdoor_batch_rule_set_rule_action_route_configuration_override_origin_group.dart';

class const GetFrontdoorBatchRuleSetRuleActionRouteConfigurationOverride({
  /// A `caching` block as defined below.
  required final pulumi.Input<
    List<GetFrontdoorBatchRuleSetRuleActionRouteConfigurationOverrideCaching>
  >
  cachings,

  /// An `originGroup` block as defined below.
  required final pulumi.Input<
    List<
      GetFrontdoorBatchRuleSetRuleActionRouteConfigurationOverrideOriginGroup
    >
  >
  originGroups,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cachings':
          pulumi.Input.mapInputValue<
            List<
              GetFrontdoorBatchRuleSetRuleActionRouteConfigurationOverrideCaching
            >,
            List<Map<String, dynamic>>
          >(
            cachings,
            (value) =>
                pulumi.Input.encodeList<
                  GetFrontdoorBatchRuleSetRuleActionRouteConfigurationOverrideCaching,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'originGroups':
          pulumi.Input.mapInputValue<
            List<
              GetFrontdoorBatchRuleSetRuleActionRouteConfigurationOverrideOriginGroup
            >,
            List<Map<String, dynamic>>
          >(
            originGroups,
            (value) =>
                pulumi.Input.encodeList<
                  GetFrontdoorBatchRuleSetRuleActionRouteConfigurationOverrideOriginGroup,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cachings: pulumi.decodeInput(
        map['cachings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFrontdoorBatchRuleSetRuleActionRouteConfigurationOverrideCaching
              .fromMap,
        ),
      ),
      originGroups: pulumi.decodeInput(
        map['originGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFrontdoorBatchRuleSetRuleActionRouteConfigurationOverrideOriginGroup
              .fromMap,
        ),
      ),
    );
  }
}
