// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ManagedClusterIngressProfileNginxResponse({
  /// Ingress type for the default NginxIngressController custom resource
  final pulumi.Input<String?>? defaultIngressControllerType,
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
        pulumi.decodeString,
      ),
    );
  }
}
