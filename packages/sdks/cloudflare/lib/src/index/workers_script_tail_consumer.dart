// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkersScriptTailConsumer({
  /// Optional environment if the Worker utilizes one.
  final pulumi.Input<String?>? environment,

  /// Optional dispatch namespace the script belongs to.
  final pulumi.Input<String?>? namespace,

  /// Name of Worker that is to be the consumer.
  required final pulumi.Input<String> service,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'environment': ?environment,
      'namespace': ?namespace,
      'service': service,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      environment: pulumi.decodeOptionalInput(
        map['environment'],
        pulumi.decodeString,
      ),
      namespace: pulumi.decodeOptionalInput(
        map['namespace'],
        pulumi.decodeString,
      ),
      service: pulumi.decodeInput(map['service'], pulumi.decodeString),
    );
  }
}
