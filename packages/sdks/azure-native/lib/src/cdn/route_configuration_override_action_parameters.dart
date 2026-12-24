// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cache_configuration.dart';
import 'origin_group_override.dart';

/// Defines the parameters for the route configuration override action.
class const RouteConfigurationOverrideActionParameters({
  /// The caching configuration associated with this rule. To disable caching, do not provide a cacheConfiguration object.
  final pulumi.Input<CacheConfiguration?>? cacheConfiguration,

  /// A reference to the origin group override configuration. Leave empty to use the default origin group on route.
  final pulumi.Input<OriginGroupOverride?>? originGroupOverride,

  /// Expected value is 'DeliveryRuleRouteConfigurationOverrideActionParameters'.
  required final pulumi.Input<String> typeName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cacheConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            CacheConfiguration,
            Map<String, dynamic>
          >(cacheConfiguration, (value) => value.toMap()),
      'originGroupOverride':
          ?pulumi.Input.mapOptionalInputValue<
            OriginGroupOverride,
            Map<String, dynamic>
          >(originGroupOverride, (value) => value.toMap()),
      'typeName': typeName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cacheConfiguration: pulumi.decodeOptionalObjectInput(
        map['cacheConfiguration'],
        CacheConfiguration.fromMap,
      ),
      originGroupOverride: pulumi.decodeOptionalObjectInput(
        map['originGroupOverride'],
        OriginGroupOverride.fromMap,
      ),
      typeName: pulumi.decodeInput(map['typeName'], pulumi.decodeString),
    );
  }
}
