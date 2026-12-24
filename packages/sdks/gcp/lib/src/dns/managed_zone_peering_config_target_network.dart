// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ManagedZonePeeringConfigTargetNetwork({
  /// The id or fully qualified URL of the VPC network to forward queries to.
  /// This should be formatted like `projects/{project}/global/networks/{network}` or
  /// `https://www.googleapis.com/compute/v1/projects/{project}/global/networks/{network}`
  required final pulumi.Input<String> networkUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'networkUrl': networkUrl};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkUrl: pulumi.decodeInput(map['networkUrl'], pulumi.decodeString),
    );
  }
}
