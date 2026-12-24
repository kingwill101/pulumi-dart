// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClientCertificateFilter({
  /// Limit to the number of records returned.
  final pulumi.Input<int?>? limit,

  /// Offset the results.
  final pulumi.Input<int?>? offset,

  /// Client Certitifcate Status to filter results by.
  /// Available values: "all", "active", "pending*reactivation", "pending*revocation", "revoked".
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'limit': ?limit,
      'offset': ?offset,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      limit: pulumi.decodeOptionalInput(map['limit'], pulumi.decodeInt),
      offset: pulumi.decodeOptionalInput(map['offset'], pulumi.decodeInt),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
