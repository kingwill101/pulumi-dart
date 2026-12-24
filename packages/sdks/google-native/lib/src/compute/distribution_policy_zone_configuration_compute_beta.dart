// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DistributionPolicyZoneConfigurationComputeBeta({
  /// The URL of the zone. The zone must exist in the region where the managed instance group is located.
  final pulumi.Input<String?>? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'zone': ?zone};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      zone: pulumi.decodeOptionalInput(map['zone'], pulumi.decodeString),
    );
  }
}
