// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The auto provisioning config.
class const DefaultRolloutSpecificationAutoProvisionConfigResponse({
  /// Whether auto provisioning for resource graph is enabled.
  final pulumi.Input<bool?>? resourceGraph,

  /// Whether auto provisioning for storage is enabled.
  final pulumi.Input<bool?>? storage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGraph': ?resourceGraph,
      'storage': ?storage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGraph: pulumi.decodeOptionalInput(
        map['resourceGraph'],
        pulumi.decodeBool,
      ),
      storage: pulumi.decodeOptionalInput(map['storage'], pulumi.decodeBool),
    );
  }
}
