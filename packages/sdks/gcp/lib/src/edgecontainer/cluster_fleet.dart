// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterFleet({
  /// (Output)
  /// The name of the managed Hub Membership resource associated to this cluster.
  /// Membership names are formatted as
  /// `projects/&lt;project-number&gt;/locations/global/membership/&lt;cluster-id&gt;`.
  final pulumi.Input<String?>? membership,

  /// The name of the Fleet host project where this cluster will be registered.
  /// Project names are formatted as
  /// `projects/&lt;project-number&gt;`.
  required final pulumi.Input<String> project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'membership': ?membership, 'project': project};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      membership: pulumi.decodeOptionalInput(
        map['membership'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
    );
  }
}
