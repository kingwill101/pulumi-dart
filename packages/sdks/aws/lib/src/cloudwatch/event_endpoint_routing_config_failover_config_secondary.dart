// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EventEndpointRoutingConfigFailoverConfigSecondary({
  /// The name of the secondary Region.
  final pulumi.Input<String?>? route,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'route': ?route};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      route: pulumi.decodeOptionalInput(map['route'], pulumi.decodeString),
    );
  }
}
