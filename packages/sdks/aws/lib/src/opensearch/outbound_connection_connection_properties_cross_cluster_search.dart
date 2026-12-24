// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const OutboundConnectionConnectionPropertiesCrossClusterSearch({
  /// Skips unavailable clusters and can only be used for cross-cluster searches. Accepted values are `ENABLED` or `DISABLED`.
  final pulumi.Input<String?>? skipUnavailable,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'skipUnavailable': ?skipUnavailable};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      skipUnavailable: pulumi.decodeOptionalInput(
        map['skipUnavailable'],
        pulumi.decodeString,
      ),
    );
  }
}
