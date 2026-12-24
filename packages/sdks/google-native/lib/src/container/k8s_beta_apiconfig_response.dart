// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// K8sBetaAPIConfig , configuration for beta APIs
class const K8sBetaAPIConfigResponse({
  /// Enabled k8s beta APIs.
  required final pulumi.Input<List<String>> enabledApis,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enabledApis': enabledApis};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabledApis: pulumi.decodeInput(
        map['enabledApis'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
