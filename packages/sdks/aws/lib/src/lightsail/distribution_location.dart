// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DistributionLocation({
  /// Availability Zone. Follows the format us-east-2a (case-sensitive).
  required final pulumi.Input<String> availabilityZone,

  /// AWS Region name.
  required final pulumi.Input<String> regionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityZone': availabilityZone,
      'regionName': regionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityZone: pulumi.decodeInput(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      regionName: pulumi.decodeInput(map['regionName'], pulumi.decodeString),
    );
  }
}
