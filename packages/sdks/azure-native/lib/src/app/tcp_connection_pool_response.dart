// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines parameters for tcp connection pooling
class const TcpConnectionPoolResponse({
  /// Maximum number of tcp connections allowed
  final pulumi.Input<int?>? maxConnections,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'maxConnections': ?maxConnections};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxConnections: pulumi.decodeOptionalInput(
        map['maxConnections'],
        pulumi.decodeInt,
      ),
    );
  }
}
