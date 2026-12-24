// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by listServerGatewayStatus.
class const ListServerGatewayStatusResult({
  /// Live message of list gateway. Status: 0 - Live
  final int? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'status': ?status};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(status: pulumi.decodeOptional(map['status'], pulumi.decodeInt));
  }
}
