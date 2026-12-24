// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_goldengate_deployment_environments_goldengate_deployment_environment.dart';

/// Result data returned by getGoldengateDeploymentEnvironments.
class const GetGoldengateDeploymentEnvironmentsResult({
  final List<
    GetGoldengateDeploymentEnvironmentsGoldengateDeploymentEnvironment
  >?
  goldengateDeploymentEnvironments,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? location,
  final String? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'goldengateDeploymentEnvironments':
          ?switch (goldengateDeploymentEnvironments) {
            null => null,
            final guardedValue =>
              pulumi.Input.encodeList<
                GetGoldengateDeploymentEnvironmentsGoldengateDeploymentEnvironment,
                Map<String, dynamic>
              >(guardedValue, (value) => value.toMap()),
          },
      'id': ?id,
      'location': ?location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      goldengateDeploymentEnvironments: pulumi.decodeOptional(
        map['goldengateDeploymentEnvironments'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGoldengateDeploymentEnvironmentsGoldengateDeploymentEnvironment
              .fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
    );
  }
}
