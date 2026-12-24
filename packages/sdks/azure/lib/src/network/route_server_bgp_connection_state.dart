// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering RouteServerBgpConnection resources.
class const RouteServerBgpConnectionState({
  /// The name which should be used for this Route Server Bgp Connection. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The peer autonomous system number for the Route Server Bgp Connection. Changing this forces a new resource to be created.
  final pulumi.Input<int?>? peerAsn,

  /// The peer ip address for the Route Server Bgp Connection. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? peerIp,

  /// The ID of the Route Server within which this Bgp connection should be created. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? routeServerId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'peerAsn': ?peerAsn,
      'peerIp': ?peerIp,
      'routeServerId': ?routeServerId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      peerAsn: pulumi.decodeOptionalInput(map['peerAsn'], pulumi.decodeInt),
      peerIp: pulumi.decodeOptionalInput(map['peerIp'], pulumi.decodeString),
      routeServerId: pulumi.decodeOptionalInput(
        map['routeServerId'],
        pulumi.decodeString,
      ),
    );
  }
}
