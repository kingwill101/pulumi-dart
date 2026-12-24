// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_goldengate_deployment_versions_goldengate_deployment_version.dart';

/// Result data returned by getGoldengateDeploymentVersions.
class const GetGoldengateDeploymentVersionsResult({
  final List<GetGoldengateDeploymentVersionsGoldengateDeploymentVersion>?
  goldengateDeploymentVersions,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? location,
  final String? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'goldengateDeploymentVersions': ?switch (goldengateDeploymentVersions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetGoldengateDeploymentVersionsGoldengateDeploymentVersion,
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
      goldengateDeploymentVersions: pulumi.decodeOptional(
        map['goldengateDeploymentVersions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGoldengateDeploymentVersionsGoldengateDeploymentVersion.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
    );
  }
}
