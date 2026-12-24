// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cloud_exadata_infrastructures_cloud_exadata_infrastructure.dart';

/// Result data returned by getCloudExadataInfrastructures.
class const GetCloudExadataInfrastructuresResult({
  /// List of Cloud Exadata Infrastructures. Returns basic information about the Cloud Exadata Infrastructures.
  final List<GetCloudExadataInfrastructuresCloudExadataInfrastructure>?
  cloudExadataInfrastructures,
  final String? region,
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
      'region': ?region,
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
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
