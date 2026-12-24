// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Requests for capacity for the pool.
class RequestsResponse {
  /// Requested capacity of the pool in GiB.
  final pulumi.Input<double?>? storage;

  /// Creates a new [RequestsResponse].
  /// [storage] Requested capacity of the pool in GiB.
  new({pulumi.Input<double?>? storage})
    : storage = storage ?? pulumi.Input.fromValue(1024);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'storage': ?storage};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      storage: pulumi.decodeOptionalInput(map['storage'], pulumi.decodeNumber),
    );
  }
}
