// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ManagedZonePrivateVisibilityConfigNetworkDnsV1beta2({
  final pulumi.Input<String?>? kind,

  /// The fully qualified URL of the VPC network to bind to. Format this URL like https://www.googleapis.com/compute/v1/projects/{project}/global/networks/{network}
  final pulumi.Input<String?>? networkUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'kind': ?kind, 'networkUrl': ?networkUrl};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      networkUrl: pulumi.decodeOptionalInput(
        map['networkUrl'],
        pulumi.decodeString,
      ),
    );
  }
}
