// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFrontdoorOriginGroupHealthProbe({
  /// Specifies the number of seconds between health probes.
  required final pulumi.Input<int> intervalInSeconds,

  /// Specifies the path relative to the origin that is used to determine the health of the origin.
  required final pulumi.Input<String> path,

  /// Specifies the protocol to use for health probe.
  required final pulumi.Input<String> protocol,

  /// Specifies the type of health probe request that is made.
  required final pulumi.Input<String> requestType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'intervalInSeconds': intervalInSeconds,
      'path': path,
      'protocol': protocol,
      'requestType': requestType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      intervalInSeconds: pulumi.decodeInput(
        map['intervalInSeconds'],
        pulumi.decodeInt,
      ),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
      requestType: pulumi.decodeInput(map['requestType'], pulumi.decodeString),
    );
  }
}
