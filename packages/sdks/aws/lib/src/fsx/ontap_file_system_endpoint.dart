// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ontap_file_system_endpoint_intercluster.dart';
import 'ontap_file_system_endpoint_management.dart';

class const OntapFileSystemEndpoint({
  /// Endpoint for managing your file system by setting up NetApp SnapMirror with other ONTAP systems. See `endpoints.intercluster` below.
  final pulumi.Input<List<OntapFileSystemEndpointIntercluster>?>? interclusters,

  /// Endpoint for managing your file system using the NetApp ONTAP CLI and NetApp ONTAP API. See `endpoints.management` below.
  final pulumi.Input<List<OntapFileSystemEndpointManagement>?>? managements,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'interclusters':
          ?pulumi.Input.mapOptionalInputValue<
            List<OntapFileSystemEndpointIntercluster>,
            List<Map<String, dynamic>>
          >(
            interclusters,
            (value) =>
                pulumi.Input.encodeList<
                  OntapFileSystemEndpointIntercluster,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'managements':
          ?pulumi.Input.mapOptionalInputValue<
            List<OntapFileSystemEndpointManagement>,
            List<Map<String, dynamic>>
          >(
            managements,
            (value) =>
                pulumi.Input.encodeList<
                  OntapFileSystemEndpointManagement,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      interclusters: pulumi.decodeOptionalInput(
        map['interclusters'],
        (value) => pulumi.decodeObjectList(
          value,
          OntapFileSystemEndpointIntercluster.fromMap,
        ),
      ),
      managements: pulumi.decodeOptionalInput(
        map['managements'],
        (value) => pulumi.decodeObjectList(
          value,
          OntapFileSystemEndpointManagement.fromMap,
        ),
      ),
    );
  }
}
