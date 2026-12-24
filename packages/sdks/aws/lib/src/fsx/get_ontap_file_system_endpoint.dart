// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_ontap_file_system_endpoint_intercluster.dart';
import 'get_ontap_file_system_endpoint_management.dart';

class const GetOntapFileSystemEndpoint({
  /// FileSystemEndpoint for managing your file system by setting up NetApp SnapMirror with other ONTAP systems. See `endpoints.intercluster` below.
  required final pulumi.Input<List<GetOntapFileSystemEndpointIntercluster>>
  interclusters,

  /// FileSystemEndpoint for managing your file system using the NetApp ONTAP CLI and NetApp ONTAP API. See `endpoints.management` below.
  required final pulumi.Input<List<GetOntapFileSystemEndpointManagement>>
  managements,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'interclusters':
          pulumi.Input.mapInputValue<
            List<GetOntapFileSystemEndpointIntercluster>,
            List<Map<String, dynamic>>
          >(
            interclusters,
            (value) =>
                pulumi.Input.encodeList<
                  GetOntapFileSystemEndpointIntercluster,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'managements':
          pulumi.Input.mapInputValue<
            List<GetOntapFileSystemEndpointManagement>,
            List<Map<String, dynamic>>
          >(
            managements,
            (value) =>
                pulumi.Input.encodeList<
                  GetOntapFileSystemEndpointManagement,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      interclusters: pulumi.decodeInput(
        map['interclusters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetOntapFileSystemEndpointIntercluster.fromMap,
        ),
      ),
      managements: pulumi.decodeInput(
        map['managements'],
        (value) => pulumi.decodeObjectList(
          value,
          GetOntapFileSystemEndpointManagement.fromMap,
        ),
      ),
    );
  }
}
