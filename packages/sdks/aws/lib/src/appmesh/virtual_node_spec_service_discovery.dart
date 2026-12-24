// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_node_spec_service_discovery_aws_cloud_map.dart';
import 'virtual_node_spec_service_discovery_dns.dart';

class const VirtualNodeSpecServiceDiscovery({
  /// Any AWS Cloud Map information for the virtual node. See `spec.service_discovery.aws_cloud_map` Block for details.
  final pulumi.Input<VirtualNodeSpecServiceDiscoveryAwsCloudMap?>? awsCloudMap,

  /// DNS service name for the virtual node. See `spec.service_discovery.dns` Block for details.
  final pulumi.Input<VirtualNodeSpecServiceDiscoveryDns?>? dns,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsCloudMap':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualNodeSpecServiceDiscoveryAwsCloudMap,
            Map<String, dynamic>
          >(awsCloudMap, (value) => value.toMap()),
      'dns':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualNodeSpecServiceDiscoveryDns,
            Map<String, dynamic>
          >(dns, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsCloudMap: pulumi.decodeOptionalObjectInput(
        map['awsCloudMap'],
        VirtualNodeSpecServiceDiscoveryAwsCloudMap.fromMap,
      ),
      dns: pulumi.decodeOptionalObjectInput(
        map['dns'],
        VirtualNodeSpecServiceDiscoveryDns.fromMap,
      ),
    );
  }
}
