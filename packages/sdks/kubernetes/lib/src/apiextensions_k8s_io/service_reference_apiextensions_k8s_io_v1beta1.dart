// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ServiceReference holds a reference to Service.legacy.k8s.io
class const ServiceReferenceApiextensionsK8sIoV1beta1({
  /// name is the name of the service. Required
  required final pulumi.Input<String> name,

  /// namespace is the namespace of the service. Required
  required final pulumi.Input<String> namespace,

  /// path is an optional URL path at which the webhook will be contacted.
  final pulumi.Input<String?>? path,

  /// port is an optional service port at which the webhook will be contacted. `port` should be a valid port number (1-65535, inclusive). Defaults to 443 for backward compatibility.
  final pulumi.Input<int?>? port,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'namespace': namespace,
      'path': ?path,
      'port': ?port,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      namespace: pulumi.decodeInput(map['namespace'], pulumi.decodeString),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
    );
  }
}
