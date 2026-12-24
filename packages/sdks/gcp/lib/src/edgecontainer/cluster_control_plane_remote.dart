// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterControlPlaneRemote({
  /// Name of the Google Distributed Cloud Edge zones where this node pool
  /// will be created. For example: `us-central1-edge-customer-a`.
  final pulumi.Input<String?>? nodeLocation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'nodeLocation': ?nodeLocation};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nodeLocation: pulumi.decodeOptionalInput(
        map['nodeLocation'],
        pulumi.decodeString,
      ),
    );
  }
}
