// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Fleet related configuration. Fleets are a Google Cloud concept for logically organizing clusters, letting you use and manage multi-cluster capabilities and apply consistent policies across your systems. See [Anthos Fleets](`https://cloud.google.com/anthos/multicluster-management/fleets`) for more details on Anthos multi-cluster capabilities using Fleets. ##
class const FleetResponse({
  /// The name of the managed fleet Membership resource associated to this cluster. Membership names are formatted as `projects//locations//memberships/`.
  required final pulumi.Input<String> membership,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'membership': membership};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      membership: pulumi.decodeInput(map['membership'], pulumi.decodeString),
    );
  }
}
