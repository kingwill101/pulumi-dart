// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetVirtualHubRouteTableRoute({
  /// A list of destination addresses for this route.
  required final pulumi.Input<List<String>> destinations,

  /// The type of destinations.
  required final pulumi.Input<String> destinationsType,

  /// The name of the Virtual Hub Route Table.
  required final pulumi.Input<String> name,

  /// The next hop's resource ID.
  required final pulumi.Input<String> nextHop,

  /// The type of next hop.
  required final pulumi.Input<String> nextHopType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinations': destinations,
      'destinationsType': destinationsType,
      'name': name,
      'nextHop': nextHop,
      'nextHopType': nextHopType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinations: pulumi.decodeInput(
        map['destinations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      destinationsType: pulumi.decodeInput(
        map['destinationsType'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      nextHop: pulumi.decodeInput(map['nextHop'], pulumi.decodeString),
      nextHopType: pulumi.decodeInput(map['nextHopType'], pulumi.decodeString),
    );
  }
}
