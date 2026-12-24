// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkersScriptBindingOutboundWorker({
  /// Entrypoint to invoke on the outbound worker.
  final pulumi.Input<String?>? entrypoint,

  /// Environment of the outbound worker.
  final pulumi.Input<String?>? environment,

  /// Name of the outbound worker.
  final pulumi.Input<String?>? service,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'entrypoint': ?entrypoint,
      'environment': ?environment,
      'service': ?service,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      entrypoint: pulumi.decodeOptionalInput(
        map['entrypoint'],
        pulumi.decodeString,
      ),
      environment: pulumi.decodeOptionalInput(
        map['environment'],
        pulumi.decodeString,
      ),
      service: pulumi.decodeOptionalInput(map['service'], pulumi.decodeString),
    );
  }
}
