// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ManagedZonePrivateVisibilityConfigNetworkResponseDnsV1beta2({
  required final pulumi.Input<String> kind,

  /// The fully qualified URL of the VPC network to bind to. Format this URL like https://www.googleapis.com/compute/v1/projects/{project}/global/networks/{network}
  required final pulumi.Input<String> networkUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'kind': kind, 'networkUrl': networkUrl};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      networkUrl: pulumi.decodeInput(map['networkUrl'], pulumi.decodeString),
    );
  }
}
