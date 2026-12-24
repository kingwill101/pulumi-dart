// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mesh_spec_egress_filter.dart';
import 'mesh_spec_service_discovery.dart';

class const MeshSpec({
  /// Egress filter rules for the service mesh. See `egressFilter` Block for details.
  final pulumi.Input<MeshSpecEgressFilter?>? egressFilter,

  /// Service discovery information for the service mesh. See `serviceDiscovery` Block for details.
  final pulumi.Input<MeshSpecServiceDiscovery?>? serviceDiscovery,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'egressFilter':
          ?pulumi.Input.mapOptionalInputValue<
            MeshSpecEgressFilter,
            Map<String, dynamic>
          >(egressFilter, (value) => value.toMap()),
      'serviceDiscovery':
          ?pulumi.Input.mapOptionalInputValue<
            MeshSpecServiceDiscovery,
            Map<String, dynamic>
          >(serviceDiscovery, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      egressFilter: pulumi.decodeOptionalObjectInput(
        map['egressFilter'],
        MeshSpecEgressFilter.fromMap,
      ),
      serviceDiscovery: pulumi.decodeOptionalObjectInput(
        map['serviceDiscovery'],
        MeshSpecServiceDiscovery.fromMap,
      ),
    );
  }
}
