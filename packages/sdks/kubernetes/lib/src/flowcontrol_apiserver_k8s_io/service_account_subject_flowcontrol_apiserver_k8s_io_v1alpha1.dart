// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ServiceAccountSubject holds detailed information for service-account-kind subject.
class const ServiceAccountSubjectFlowcontrolApiserverK8sIoV1alpha1({
  /// `name` is the name of matching ServiceAccount objects, or "*" to match regardless of name. Required.
  required final pulumi.Input<String> name,

  /// `namespace` is the namespace of matching ServiceAccount objects. Required.
  required final pulumi.Input<String> namespace,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'namespace': namespace};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      namespace: pulumi.decodeInput(map['namespace'], pulumi.decodeString),
    );
  }
}
