// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'permission_constraint.dart';

/// [Deprecated] All fields defined in a permission are ANDed.
class const Permission({
  /// Extra custom constraints. The constraints are ANDed together.
  final pulumi.Input<List<PermissionConstraint>?>? constraints,

  /// Used in Ingress or Egress Gateway cases to specify hosts that the policy applies to. Exact match, prefix match, and suffix match are supported.
  final pulumi.Input<List<String>?>? hosts,

  /// HTTP method.
  final pulumi.Input<List<String>?>? methods,

  /// Negate of hosts. Specifies exclusions.
  final pulumi.Input<List<String>?>? notHosts,

  /// Negate of methods. Specifies exclusions.
  final pulumi.Input<List<String>?>? notMethods,

  /// Negate of paths. Specifies exclusions.
  final pulumi.Input<List<String>?>? notPaths,

  /// Negate of ports. Specifies exclusions.
  final pulumi.Input<List<String>?>? notPorts,

  /// HTTP request paths or gRPC methods. Exact match, prefix match, and suffix match are supported.
  final pulumi.Input<List<String>?>? paths,

  /// Port names or numbers.
  final pulumi.Input<List<String>?>? ports,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'constraints':
          ?pulumi.Input.mapOptionalInputValue<
            List<PermissionConstraint>,
            List<Map<String, dynamic>>
          >(
            constraints,
            (value) =>
                pulumi.Input.encodeList<
                  PermissionConstraint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'hosts': ?hosts,
      'methods': ?methods,
      'notHosts': ?notHosts,
      'notMethods': ?notMethods,
      'notPaths': ?notPaths,
      'notPorts': ?notPorts,
      'paths': ?paths,
      'ports': ?ports,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      constraints: pulumi.decodeOptionalInput(
        map['constraints'],
        (value) => pulumi.decodeObjectList(value, PermissionConstraint.fromMap),
      ),
      hosts: pulumi.decodeOptionalInput(
        map['hosts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      methods: pulumi.decodeOptionalInput(
        map['methods'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      notHosts: pulumi.decodeOptionalInput(
        map['notHosts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      notMethods: pulumi.decodeOptionalInput(
        map['notMethods'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      notPaths: pulumi.decodeOptionalInput(
        map['notPaths'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      notPorts: pulumi.decodeOptionalInput(
        map['notPorts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      paths: pulumi.decodeOptionalInput(
        map['paths'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ports: pulumi.decodeOptionalInput(
        map['ports'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
