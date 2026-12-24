// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetWorkersScriptsResultTailConsumer({
  /// Optional environment if the Worker utilizes one.
  required final pulumi.Input<String> environment,

  /// Optional dispatch namespace the script belongs to.
  required final pulumi.Input<String> namespace,

  /// Name of Worker that is to be the consumer.
  required final pulumi.Input<String> service,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'environment': environment,
      'namespace': namespace,
      'service': service,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      environment: pulumi.decodeInput(map['environment'], pulumi.decodeString),
      namespace: pulumi.decodeInput(map['namespace'], pulumi.decodeString),
      service: pulumi.decodeInput(map['service'], pulumi.decodeString),
    );
  }
}
