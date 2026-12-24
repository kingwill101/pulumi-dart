// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_connector_egress_config_vpc_lattice.dart';

class const GetConnectorEgressConfig({
  /// VPC Lattice configuration. Contains the following attributes:
  required final pulumi.Input<List<GetConnectorEgressConfigVpcLattice>>
  vpcLattices,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'vpcLattices':
          pulumi.Input.mapInputValue<
            List<GetConnectorEgressConfigVpcLattice>,
            List<Map<String, dynamic>>
          >(
            vpcLattices,
            (value) =>
                pulumi.Input.encodeList<
                  GetConnectorEgressConfigVpcLattice,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      vpcLattices: pulumi.decodeInput(
        map['vpcLattices'],
        (value) => pulumi.decodeObjectList(
          value,
          GetConnectorEgressConfigVpcLattice.fromMap,
        ),
      ),
    );
  }
}
