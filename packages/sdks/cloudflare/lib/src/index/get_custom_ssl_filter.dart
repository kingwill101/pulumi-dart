// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetCustomSslFilter({
  /// Whether to match all search requirements or at least one (any).
  /// Available values: "any", "all".
  required final pulumi.Input<String> match,

  /// Status of the zone's custom SSL.
  /// Available values: "active", "expired", "deleted", "pending", "initializing".
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'match': match, 'status': ?status};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      match: pulumi.decodeInput(map['match'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
