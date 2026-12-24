// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_mesh_spec_egress_filter.dart';
import 'get_mesh_spec_service_discovery.dart';

class const GetMeshSpec({
  required final pulumi.Input<List<GetMeshSpecEgressFilter>> egressFilters,
  required final pulumi.Input<List<GetMeshSpecServiceDiscovery>>
  serviceDiscoveries,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'egressFilters':
          pulumi.Input.mapInputValue<
            List<GetMeshSpecEgressFilter>,
            List<Map<String, dynamic>>
          >(
            egressFilters,
            (value) =>
                pulumi.Input.encodeList<
                  GetMeshSpecEgressFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'serviceDiscoveries':
          pulumi.Input.mapInputValue<
            List<GetMeshSpecServiceDiscovery>,
            List<Map<String, dynamic>>
          >(
            serviceDiscoveries,
            (value) =>
                pulumi.Input.encodeList<
                  GetMeshSpecServiceDiscovery,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      egressFilters: pulumi.decodeInput(
        map['egressFilters'],
        (value) =>
            pulumi.decodeObjectList(value, GetMeshSpecEgressFilter.fromMap),
      ),
      serviceDiscoveries: pulumi.decodeInput(
        map['serviceDiscoveries'],
        (value) =>
            pulumi.decodeObjectList(value, GetMeshSpecServiceDiscovery.fromMap),
      ),
    );
  }
}
