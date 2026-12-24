// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cache_configuration.dart';
import 'sub_resource.dart';

/// Describes Forwarding Route.
class const ForwardingConfiguration({
  /// A reference to the BackendPool which this rule routes to.
  final pulumi.Input<SubResource?>? backendPool,

  /// The caching configuration associated with this rule.
  final pulumi.Input<CacheConfiguration?>? cacheConfiguration,

  /// A custom path used to rewrite resource paths matched by this rule. Leave empty to use incoming path.
  final pulumi.Input<String?>? customForwardingPath,

  /// Protocol this rule will use when forwarding traffic to backends.
  final pulumi.Input<dynamic>? forwardingProtocol,

  /// Expected value is '#Microsoft.Azure.FrontDoor.Models.FrontdoorForwardingConfiguration'.
  required final pulumi.Input<String> odataType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendPool':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(backendPool, (value) => value.toMap()),
      'cacheConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            CacheConfiguration,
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
        SubResource.fromMap,
      ),
      cacheConfiguration: pulumi.decodeOptionalObjectInput(
        map['cacheConfiguration'],
        CacheConfiguration.fromMap,
      ),
      customForwardingPath: pulumi.decodeOptionalInput(
        map['customForwardingPath'],
        pulumi.decodeString,
      ),
      forwardingProtocol: pulumi.decodeOptionalInput(
        map['forwardingProtocol'],
        (value) => value,
      ),
      odataType: pulumi.decodeInput(map['odataType'], pulumi.decodeString),
    );
  }
}
