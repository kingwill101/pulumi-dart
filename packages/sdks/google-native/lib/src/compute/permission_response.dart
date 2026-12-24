// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'permission_constraint_response.dart';

/// [Deprecated] All fields defined in a permission are ANDed.
class const PermissionResponse({
  /// Extra custom constraints. The constraints are ANDed together.
  required final pulumi.Input<List<PermissionConstraintResponse>> constraints,

  /// Used in Ingress or Egress Gateway cases to specify hosts that the policy applies to. Exact match, prefix match, and suffix match are supported.
  required final pulumi.Input<List<String>> hosts,

  /// HTTP method.
  required final pulumi.Input<List<String>> methods,

  /// Negate of hosts. Specifies exclusions.
  required final pulumi.Input<List<String>> notHosts,

  /// Negate of methods. Specifies exclusions.
  required final pulumi.Input<List<String>> notMethods,

  /// Negate of paths. Specifies exclusions.
  required final pulumi.Input<List<String>> notPaths,

  /// Negate of ports. Specifies exclusions.
  required final pulumi.Input<List<String>> notPorts,

  /// HTTP request paths or gRPC methods. Exact match, prefix match, and suffix match are supported.
  required final pulumi.Input<List<String>> paths,

  /// Port names or numbers.
  required final pulumi.Input<List<String>> ports,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'constraints':
          pulumi.Input.mapInputValue<
            List<PermissionConstraintResponse>,
            List<Map<String, dynamic>>
          >(
            constraints,
            (value) =>
                pulumi.Input.encodeList<
                  PermissionConstraintResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'hosts': hosts,
      'methods': methods,
      'notHosts': notHosts,
      'notMethods': notMethods,
      'notPaths': notPaths,
      'notPorts': notPorts,
      'paths': paths,
      'ports': ports,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      constraints: pulumi.decodeInput(
        map['constraints'],
        (value) => pulumi.decodeObjectList(
          value,
          PermissionConstraintResponse.fromMap,
        ),
      ),
      hosts: pulumi.decodeInput(
        map['hosts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      methods: pulumi.decodeInput(
        map['methods'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      notHosts: pulumi.decodeInput(
        map['notHosts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      notMethods: pulumi.decodeInput(
        map['notMethods'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      notPaths: pulumi.decodeInput(
        map['notPaths'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      notPorts: pulumi.decodeInput(
        map['notPorts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      paths: pulumi.decodeInput(
        map['paths'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ports: pulumi.decodeInput(
        map['ports'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
