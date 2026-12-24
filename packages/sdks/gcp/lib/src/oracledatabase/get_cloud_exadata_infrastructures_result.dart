// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cloud_exadata_infrastructures_cloud_exadata_infrastructure.dart';

/// Result data returned by getCloudExadataInfrastructures.
class const GetCloudExadataInfrastructuresResult({
  final List<GetCloudExadataInfrastructuresCloudExadataInfrastructure>?
  cloudExadataInfrastructures,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? location,
  final String? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudExadataInfrastructures': ?switch (cloudExadataInfrastructures) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetCloudExadataInfrastructuresCloudExadataInfrastructure,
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
      cloudExadataInfrastructures: pulumi.decodeOptional(
        map['cloudExadataInfrastructures'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCloudExadataInfrastructuresCloudExadataInfrastructure.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
    );
  }
}
