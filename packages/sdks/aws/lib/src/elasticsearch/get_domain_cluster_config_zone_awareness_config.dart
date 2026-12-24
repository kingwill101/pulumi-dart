// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDomainClusterConfigZoneAwarenessConfig({
  /// Number of availability zones used.
  required final pulumi.Input<int> availabilityZoneCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'availabilityZoneCount': availabilityZoneCount};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityZoneCount: pulumi.decodeInput(
        map['availabilityZoneCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
