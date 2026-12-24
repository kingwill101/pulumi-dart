// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The name of the partner router to establish a connection to within the ground station.
class const L2ConnectionsPropertiesResponseGroundStationPartnerRouter({
  /// The unique name of the partner router that cross-connects with the Orbital Edge Router at the ground station site.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(name: pulumi.decodeInput(map['name'], pulumi.decodeString));
  }
}
