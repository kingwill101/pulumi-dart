// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Server
class const DeploymentServerResponse({
  /// Base runtime URLs for this deployment.
  final pulumi.Input<List<String>?>? runtimeUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'runtimeUri': ?runtimeUri};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      runtimeUri: pulumi.decodeOptionalInput(
        map['runtimeUri'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
