// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'object_reference.dart';

/// EndpointAddress is a tuple that describes single IP address. Deprecated: This API is deprecated in v1.33+.
class const EndpointAddress({
  /// The Hostname of this endpoint
  final pulumi.Input<String?>? hostname,

  /// The IP of this endpoint. May not be loopback (127.0.0.0/8 or ::1), link-local (169.254.0.0/16 or fe80::/10), or link-local multicast (224.0.0.0/24 or ff02::/16).
  required final pulumi.Input<String> ip,

  /// Optional: Node hosting this endpoint. This can be used to determine endpoints local to a node.
  final pulumi.Input<String?>? nodeName,

  /// Reference to object providing the endpoint.
  final pulumi.Input<ObjectReference?>? targetRef,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostname': ?hostname,
      'ip': ip,
      'nodeName': ?nodeName,
      'targetRef':
          ?pulumi.Input.mapOptionalInputValue<
            ObjectReference,
            Map<String, dynamic>
          >(targetRef, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostname: pulumi.decodeOptionalInput(
        map['hostname'],
        pulumi.decodeString,
      ),
      ip: pulumi.decodeInput(map['ip'], pulumi.decodeString),
      nodeName: pulumi.decodeOptionalInput(
        map['nodeName'],
        pulumi.decodeString,
      ),
      targetRef: pulumi.decodeOptionalObjectInput(
        map['targetRef'],
        ObjectReference.fromMap,
      ),
    );
  }
}
