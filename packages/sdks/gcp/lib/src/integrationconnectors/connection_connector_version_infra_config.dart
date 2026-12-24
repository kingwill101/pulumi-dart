// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectionConnectorVersionInfraConfig({
  /// (Output)
  /// Max QPS supported by the connector version before throttling of requests.
  final pulumi.Input<String?>? ratelimitThreshold,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ratelimitThreshold': ?ratelimitThreshold};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ratelimitThreshold: pulumi.decodeOptionalInput(
        map['ratelimitThreshold'],
        pulumi.decodeString,
      ),
    );
  }
}
