// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connector_egress_config_vpc_lattice.dart';

class const ConnectorEgressConfig({
  /// VPC Lattice configuration for routing connector traffic through customer VPCs. See `vpcLattice` Block below.
  final pulumi.Input<ConnectorEgressConfigVpcLattice?>? vpcLattice,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'vpcLattice':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectorEgressConfigVpcLattice,
            Map<String, dynamic>
          >(vpcLattice, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      vpcLattice: pulumi.decodeOptionalObjectInput(
        map['vpcLattice'],
        ConnectorEgressConfigVpcLattice.fromMap,
      ),
    );
  }
}
