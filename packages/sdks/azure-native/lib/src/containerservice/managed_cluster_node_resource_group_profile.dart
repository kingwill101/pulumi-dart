// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Node resource group lockdown profile for a managed cluster.
class const ManagedClusterNodeResourceGroupProfile({
  /// The restriction level applied to the cluster's node resource group. If not specified, the default is 'Unrestricted'
  final pulumi.Input<dynamic>? restrictionLevel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'restrictionLevel': ?restrictionLevel};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      restrictionLevel: pulumi.decodeOptionalInput(
        map['restrictionLevel'],
        (value) => value,
      ),
    );
  }
}
