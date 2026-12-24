// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VirtualHubRouteTableRoute({
  /// A list of destination addresses for this route.
  required final pulumi.Input<List<String>> destinations,

  /// The type of destinations. Possible values are `CIDR`, `ResourceId` and `Service`.
  required final pulumi.Input<String> destinationsType,

  /// The name which should be used for this route.
  required final pulumi.Input<String> name,

  /// The next hop's resource ID.
  required final pulumi.Input<String> nextHop,

  /// The type of next hop. Currently the only possible value is `ResourceId`. Defaults to `ResourceId`.
  ///
  /// &gt; **Note:** The Routes can alternatively be created using the virtualHubRouteTableRoute resource. Using both inline and external routes is not supported and may result in unexpected configuration.
  final pulumi.Input<String?>? nextHopType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinations': destinations,
      'destinationsType': destinationsType,
      'name': name,
      'nextHop': nextHop,
      'nextHopType': ?nextHopType,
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
      nextHopType: pulumi.decodeOptionalInput(
        map['nextHopType'],
        pulumi.decodeString,
      ),
    );
  }
}
