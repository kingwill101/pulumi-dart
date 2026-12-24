// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ManagedZoneForwardingConfigOutboundEndpoint({
  /// Specified as a resource path including project and region.
  /// This should be formatted like
  /// `projects/{project}/locations/{location}/outboundEndpoints/{endpoint}`
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(name: pulumi.decodeInput(map['name'], pulumi.decodeString));
  }
}
