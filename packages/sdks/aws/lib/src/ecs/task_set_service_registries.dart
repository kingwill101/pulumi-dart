// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TaskSetServiceRegistries({
  /// Container name value, already specified in the task definition, to be used for your service discovery service.
  final pulumi.Input<String?>? containerName,

  /// Port value, already specified in the task definition, to be used for your service discovery service.
  final pulumi.Input<int?>? containerPort,

  /// Port value used if your Service Discovery service specified an SRV record.
  final pulumi.Input<int?>? port,

  /// ARN of the Service Registry. The currently supported service registry is Amazon Route 53 Auto Naming Service (`aws.servicediscovery.Service` resource). For more information, see [Service](https://docs.aws.amazon.com/Route53/latest/APIReference/API_autonaming_Service.html).
  required final pulumi.Input<String> registryArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerName': ?containerName,
      'containerPort': ?containerPort,
      'port': ?port,
      'registryArn': registryArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerName: pulumi.decodeOptionalInput(
        map['containerName'],
        pulumi.decodeString,
      ),
      containerPort: pulumi.decodeOptionalInput(
        map['containerPort'],
        pulumi.decodeInt,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      registryArn: pulumi.decodeInput(map['registryArn'], pulumi.decodeString),
    );
  }
}
