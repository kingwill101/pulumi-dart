// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetServiceServiceRegistry({
  /// Name of the container to associate with the load balancer.
  required final pulumi.Input<String> containerName,

  /// Port on the container to associate with the load balancer.
  required final pulumi.Input<int> containerPort,

  /// Port value for service discovery
  required final pulumi.Input<int> port,

  /// ARN of the service registry
  required final pulumi.Input<String> registryArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerName': containerName,
      'containerPort': containerPort,
      'port': port,
      'registryArn': registryArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerName: pulumi.decodeInput(
        map['containerName'],
        pulumi.decodeString,
      ),
      containerPort: pulumi.decodeInput(map['containerPort'], pulumi.decodeInt),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      registryArn: pulumi.decodeInput(map['registryArn'], pulumi.decodeString),
    );
  }
}
