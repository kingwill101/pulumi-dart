// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cache_configuration_response.dart';
import 'sub_resource_response.dart';

/// Describes Forwarding Route.
class const ForwardingConfigurationResponse({
  /// A reference to the BackendPool which this rule routes to.
  final pulumi.Input<SubResourceResponse?>? backendPool,

  /// The caching configuration associated with this rule.
  final pulumi.Input<CacheConfigurationResponse?>? cacheConfiguration,

  /// A custom path used to rewrite resource paths matched by this rule. Leave empty to use incoming path.
  final pulumi.Input<String?>? customForwardingPath,

  /// Protocol this rule will use when forwarding traffic to backends.
  final pulumi.Input<String?>? forwardingProtocol,

  /// Expected value is '#Microsoft.Azure.FrontDoor.Models.FrontdoorForwardingConfiguration'.
  required final pulumi.Input<String> odataType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendPool':
          ?pulumi.Input.mapOptionalInputValue<
            SubResourceResponse,
            Map<String, dynamic>
          >(backendPool, (value) => value.toMap()),
      'cacheConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            CacheConfigurationResponse,
            Map<String, dynamic>
          >(cacheConfiguration, (value) => value.toMap()),
      'customForwardingPath': ?customForwardingPath,
      'forwardingProtocol': ?forwardingProtocol,
      'odataType': odataType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendPool: pulumi.decodeOptionalObjectInput(
        map['backendPool'],
        SubResourceResponse.fromMap,
      ),
      cacheConfiguration: pulumi.decodeOptionalObjectInput(
        map['cacheConfiguration'],
        CacheConfigurationResponse.fromMap,
      ),
      customForwardingPath: pulumi.decodeOptionalInput(
        map['customForwardingPath'],
        pulumi.decodeString,
      ),
      forwardingProtocol: pulumi.decodeOptionalInput(
        map['forwardingProtocol'],
        pulumi.decodeString,
      ),
      odataType: pulumi.decodeInput(map['odataType'], pulumi.decodeString),
    );
  }
}
