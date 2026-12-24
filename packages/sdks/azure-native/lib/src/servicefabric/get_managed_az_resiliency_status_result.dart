// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_az_status_response.dart';

/// Result data returned by getManagedAzResiliencyStatus.
class const GetManagedAzResiliencyStatusResult({
  /// List of Managed VM Sizes for Service Fabric Managed Clusters.
  final List<ResourceAzStatusResponse>? baseResourceStatus,

  /// URL to get the next set of Managed VM Sizes if there are any.
  final bool? isClusterZoneResilient,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'baseResourceStatus': ?switch (baseResourceStatus) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ResourceAzStatusResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'isClusterZoneResilient': ?isClusterZoneResilient,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      baseResourceStatus: pulumi.decodeOptional(
        map['baseResourceStatus'],
        (value) =>
            pulumi.decodeObjectList(value, ResourceAzStatusResponse.fromMap),
      ),
      isClusterZoneResilient: pulumi.decodeOptional(
        map['isClusterZoneResilient'],
        pulumi.decodeBool,
      ),
    );
  }
}
