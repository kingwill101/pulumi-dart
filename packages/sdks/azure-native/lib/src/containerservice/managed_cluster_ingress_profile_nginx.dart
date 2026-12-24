// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ManagedClusterIngressProfileNginx({
  /// Ingress type for the default NginxIngressController custom resource
  final pulumi.Input<dynamic>? defaultIngressControllerType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultIngressControllerType': ?defaultIngressControllerType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultIngressControllerType: pulumi.decodeOptionalInput(
        map['defaultIngressControllerType'],
        (value) => value,
      ),
    );
  }
}
