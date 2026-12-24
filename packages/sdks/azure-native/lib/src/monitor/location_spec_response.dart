// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LocationSpecResponse({
  /// Name of location.
  final pulumi.Input<String?>? location,

  /// The resource provisioning state in this location.
  final pulumi.Input<String?>? provisioningStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'provisioningStatus': ?provisioningStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      provisioningStatus: pulumi.decodeOptionalInput(
        map['provisioningStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
