// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Kubernetes storage class info.
class const KubernetesRoleStorageClassInfoResponse({
  /// Storage class name.
  required final pulumi.Input<String> name,

  /// If provisioned storage is posix compliant.
  required final pulumi.Input<String> posixCompliant,

  /// Storage class type.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'posixCompliant': posixCompliant,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      posixCompliant: pulumi.decodeInput(
        map['posixCompliant'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
