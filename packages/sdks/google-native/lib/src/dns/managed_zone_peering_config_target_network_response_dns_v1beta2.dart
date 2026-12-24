// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ManagedZonePeeringConfigTargetNetworkResponseDnsV1beta2({
  /// The time at which the zone was deactivated, in RFC 3339 date-time format. An empty string indicates that the peering connection is active. The producer network can deactivate a zone. The zone is automatically deactivated if the producer network that the zone targeted is deleted. Output only.
  required final pulumi.Input<String> deactivateTime,
  required final pulumi.Input<String> kind,

  /// The fully qualified URL of the VPC network to forward queries to. This should be formatted like https://www.googleapis.com/compute/v1/projects/{project}/global/networks/{network}
  required final pulumi.Input<String> networkUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deactivateTime': deactivateTime,
      'kind': kind,
      'networkUrl': networkUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deactivateTime: pulumi.decodeInput(
        map['deactivateTime'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      networkUrl: pulumi.decodeInput(map['networkUrl'], pulumi.decodeString),
    );
  }
}
