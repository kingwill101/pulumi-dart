// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_reference.dart';

/// Defines the parameters for the origin group override configuration.
class const OriginGroupOverride({
  /// Protocol this rule will use when forwarding traffic to backends.
  final pulumi.Input<dynamic>? forwardingProtocol,

  /// defines the OriginGroup that would override the DefaultOriginGroup on route.
  final pulumi.Input<ResourceReference?>? originGroup,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'forwardingProtocol': ?forwardingProtocol,
      'originGroup':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceReference,
            Map<String, dynamic>
          >(originGroup, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      forwardingProtocol: pulumi.decodeOptionalInput(
        map['forwardingProtocol'],
        (value) => value,
      ),
      originGroup: pulumi.decodeOptionalObjectInput(
        map['originGroup'],
        ResourceReference.fromMap,
      ),
    );
  }
}
