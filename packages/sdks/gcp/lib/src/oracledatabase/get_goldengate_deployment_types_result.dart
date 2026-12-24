// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_goldengate_deployment_types_goldengate_deployment_type.dart';

/// Result data returned by getGoldengateDeploymentTypes.
class const GetGoldengateDeploymentTypesResult({
  final List<GetGoldengateDeploymentTypesGoldengateDeploymentType>?
  goldengateDeploymentTypes,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? location,
  final String? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'goldengateDeploymentTypes': ?switch (goldengateDeploymentTypes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetGoldengateDeploymentTypesGoldengateDeploymentType,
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
      goldengateDeploymentTypes: pulumi.decodeOptional(
        map['goldengateDeploymentTypes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGoldengateDeploymentTypesGoldengateDeploymentType.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
    );
  }
}
