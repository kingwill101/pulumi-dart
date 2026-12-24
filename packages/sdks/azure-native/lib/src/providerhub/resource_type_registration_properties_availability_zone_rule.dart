// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The availability zone rule.
class const ResourceTypeRegistrationPropertiesAvailabilityZoneRule({
  final pulumi.Input<dynamic>? availabilityZonePolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'availabilityZonePolicy': ?availabilityZonePolicy};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityZonePolicy: pulumi.decodeOptionalInput(
        map['availabilityZonePolicy'],
        (value) => value,
      ),
    );
  }
}
