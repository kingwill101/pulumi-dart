// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetWorkerVersionsResultBindingOutboundWorker({
  /// Entrypoint to invoke on the outbound worker.
  required final pulumi.Input<String> entrypoint,

  /// Environment of the outbound worker.
  required final pulumi.Input<String> environment,

  /// Name of the outbound worker.
  required final pulumi.Input<String> service,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'entrypoint': entrypoint,
      'environment': environment,
      'service': service,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      entrypoint: pulumi.decodeInput(map['entrypoint'], pulumi.decodeString),
      environment: pulumi.decodeInput(map['environment'], pulumi.decodeString),
      service: pulumi.decodeInput(map['service'], pulumi.decodeString),
    );
  }
}
