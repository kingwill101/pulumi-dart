// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cache_configuration_response.dart';
import 'origin_group_override_response.dart';

/// Defines the parameters for the route configuration override action.
class const RouteConfigurationOverrideActionParametersResponse({
  /// The caching configuration associated with this rule. To disable caching, do not provide a cacheConfiguration object.
  final pulumi.Input<CacheConfigurationResponse?>? cacheConfiguration,

  /// A reference to the origin group override configuration. Leave empty to use the default origin group on route.
  final pulumi.Input<OriginGroupOverrideResponse?>? originGroupOverride,

  /// Expected value is 'DeliveryRuleRouteConfigurationOverrideActionParameters'.
  required final pulumi.Input<String> typeName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cacheConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            CacheConfigurationResponse,
            Map<String, dynamic>
          >(cacheConfiguration, (value) => value.toMap()),
      'originGroupOverride':
          ?pulumi.Input.mapOptionalInputValue<
            OriginGroupOverrideResponse,
            Map<String, dynamic>
          >(originGroupOverride, (value) => value.toMap()),
      'typeName': typeName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cacheConfiguration: pulumi.decodeOptionalObjectInput(
        map['cacheConfiguration'],
        CacheConfigurationResponse.fromMap,
      ),
      originGroupOverride: pulumi.decodeOptionalObjectInput(
        map['originGroupOverride'],
        OriginGroupOverrideResponse.fromMap,
      ),
      typeName: pulumi.decodeInput(map['typeName'], pulumi.decodeString),
    );
  }
}
