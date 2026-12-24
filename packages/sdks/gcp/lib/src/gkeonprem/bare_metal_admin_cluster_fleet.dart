// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BareMetalAdminClusterFleet({
  /// (Output)
  /// The name of the managed Hub Membership resource associated to this cluster.
  /// Membership names are formatted as
  /// `projects/&lt;project-number&gt;/locations/&lt;location&gt;/memberships/&lt;cluster-id&gt;`.
  final pulumi.Input<String?>? membership,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'membership': ?membership};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      membership: pulumi.decodeOptionalInput(
        map['membership'],
        pulumi.decodeString,
      ),
    );
  }
}
