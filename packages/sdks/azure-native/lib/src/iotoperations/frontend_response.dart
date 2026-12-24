// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The desired properties of the frontend instances of the Broker
class FrontendResponse {
  /// The desired number of frontend instances (pods).
  final pulumi.Input<int> replicas;

  /// Number of logical frontend workers per instance (pod).
  final pulumi.Input<int?>? workers;

  /// Creates a new [FrontendResponse].
  /// [replicas] The desired number of frontend instances (pods).
  /// [workers] Number of logical frontend workers per instance (pod).
  new({required this.replicas, pulumi.Input<int?>? workers})
    : workers = workers ?? pulumi.Input.fromValue(2);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'replicas': replicas, 'workers': ?workers};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      replicas: pulumi.decodeInput(map['replicas'], pulumi.decodeInt),
      workers: pulumi.decodeOptionalInput(map['workers'], pulumi.decodeInt),
    );
  }
}
