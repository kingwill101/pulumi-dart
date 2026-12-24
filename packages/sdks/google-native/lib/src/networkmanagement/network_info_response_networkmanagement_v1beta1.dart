// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// For display only. Metadata associated with a Compute Engine network.
class const NetworkInfoResponseNetworkmanagementV1beta1({
  /// Name of a Compute Engine network.
  required final pulumi.Input<String> displayName,

  /// The IP range that matches the test.
  required final pulumi.Input<String> matchedIpRange,

  /// URI of a Compute Engine network.
  required final pulumi.Input<String> uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': displayName,
      'matchedIpRange': matchedIpRange,
      'uri': uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      matchedIpRange: pulumi.decodeInput(
        map['matchedIpRange'],
        pulumi.decodeString,
      ),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
    );
  }
}
