// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// For display only. Metadata associated with a Compute Engine route.
class const RouteInfoResponseNetworkmanagementV1beta1({
  /// Destination IP range of the route.
  required final pulumi.Input<String> destIpRange,

  /// Destination port ranges of the route. Policy based routes only.
  required final pulumi.Input<List<String>> destPortRanges,

  /// Name of a route.
  required final pulumi.Input<String> displayName,

  /// Instance tags of the route.
  required final pulumi.Input<List<String>> instanceTags,

  /// URI of a NCC Hub. NCC_HUB routes only.
  required final pulumi.Input<String> nccHubUri,

  /// URI of a NCC Spoke. NCC_HUB routes only.
  required final pulumi.Input<String> nccSpokeUri,

  /// URI of a Compute Engine network. NETWORK routes only.
  required final pulumi.Input<String> networkUri,

  /// Next hop of the route.
  required final pulumi.Input<String> nextHop,

  /// Type of next hop.
  required final pulumi.Input<String> nextHopType,

  /// Priority of the route.
  required final pulumi.Input<int> priority,

  /// Protocols of the route. Policy based routes only.
  required final pulumi.Input<List<String>> protocols,

  /// Indicates where route is applicable.
  required final pulumi.Input<String> routeScope,

  /// Type of route.
  required final pulumi.Input<String> routeType,

  /// Source IP address range of the route. Policy based routes only.
  required final pulumi.Input<String> srcIpRange,

  /// Source port ranges of the route. Policy based routes only.
  required final pulumi.Input<List<String>> srcPortRanges,

  /// URI of a route. Dynamic, peering static and peering dynamic routes do not have an URI. Advertised route from Google Cloud VPC to on-premises network also does not have an URI.
  required final pulumi.Input<String> uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destIpRange': destIpRange,
      'destPortRanges': destPortRanges,
      'displayName': displayName,
      'instanceTags': instanceTags,
      'nccHubUri': nccHubUri,
      'nccSpokeUri': nccSpokeUri,
      'networkUri': networkUri,
      'nextHop': nextHop,
      'nextHopType': nextHopType,
      'priority': priority,
      'protocols': protocols,
      'routeScope': routeScope,
      'routeType': routeType,
      'srcIpRange': srcIpRange,
      'srcPortRanges': srcPortRanges,
      'uri': uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destIpRange: pulumi.decodeInput(map['destIpRange'], pulumi.decodeString),
      destPortRanges: pulumi.decodeInput(
        map['destPortRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      instanceTags: pulumi.decodeInput(
        map['instanceTags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      nccHubUri: pulumi.decodeInput(map['nccHubUri'], pulumi.decodeString),
      nccSpokeUri: pulumi.decodeInput(map['nccSpokeUri'], pulumi.decodeString),
      networkUri: pulumi.decodeInput(map['networkUri'], pulumi.decodeString),
      nextHop: pulumi.decodeInput(map['nextHop'], pulumi.decodeString),
      nextHopType: pulumi.decodeInput(map['nextHopType'], pulumi.decodeString),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
      protocols: pulumi.decodeInput(
        map['protocols'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      routeScope: pulumi.decodeInput(map['routeScope'], pulumi.decodeString),
      routeType: pulumi.decodeInput(map['routeType'], pulumi.decodeString),
      srcIpRange: pulumi.decodeInput(map['srcIpRange'], pulumi.decodeString),
      srcPortRanges: pulumi.decodeInput(
        map['srcPortRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
    );
  }
}
