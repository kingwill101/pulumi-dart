// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_virtual_node_spec_service_discovery_aws_cloud_map.dart';
import 'get_virtual_node_spec_service_discovery_dn.dart';

class const GetVirtualNodeSpecServiceDiscovery({
  /// AWS Cloud Map information for the virtual node. See `spec.service_discovery.aws_cloud_map` Block for details.
  required final pulumi.Input<
    List<GetVirtualNodeSpecServiceDiscoveryAwsCloudMap>
  >
  awsCloudMaps,

  /// DNS service name for the virtual node. See `spec.service_discovery.dns` Block for details.
  required final pulumi.Input<List<GetVirtualNodeSpecServiceDiscoveryDn>> dns,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsCloudMaps':
          pulumi.Input.mapInputValue<
            List<GetVirtualNodeSpecServiceDiscoveryAwsCloudMap>,
            List<Map<String, dynamic>>
          >(
            awsCloudMaps,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualNodeSpecServiceDiscoveryAwsCloudMap,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dns':
          pulumi.Input.mapInputValue<
            List<GetVirtualNodeSpecServiceDiscoveryDn>,
            List<Map<String, dynamic>>
          >(
            dns,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualNodeSpecServiceDiscoveryDn,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsCloudMaps: pulumi.decodeInput(
        map['awsCloudMaps'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualNodeSpecServiceDiscoveryAwsCloudMap.fromMap,
        ),
      ),
      dns: pulumi.decodeInput(
        map['dns'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualNodeSpecServiceDiscoveryDn.fromMap,
        ),
      ),
    );
  }
}
