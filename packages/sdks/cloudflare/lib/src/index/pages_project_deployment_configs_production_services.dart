// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PagesProjectDeploymentConfigsProductionServices({
  /// The entrypoint to bind to.
  final pulumi.Input<String?>? entrypoint,

  /// The Service environment.
  final pulumi.Input<String?>? environment,

  /// The Service name.
  required final pulumi.Input<String> service,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'entrypoint': ?entrypoint,
      'environment': ?environment,
      'service': service,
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
      service: pulumi.decodeInput(map['service'], pulumi.decodeString),
    );
  }
}
