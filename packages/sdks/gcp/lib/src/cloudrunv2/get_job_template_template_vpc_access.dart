// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_job_template_template_vpc_access_network_interface.dart';

class const GetJobTemplateTemplateVpcAccess({
  /// VPC Access connector name. Format: projects/{project}/locations/{location}/connectors/{connector}, where {project} can be project id or number.
  required final pulumi.Input<String> connector,

  /// Traffic VPC egress settings. Possible values: ["ALL_TRAFFIC", "PRIVATE_RANGES_ONLY"]
  required final pulumi.Input<String> egress,

  /// Direct VPC egress settings. Currently only single network interface is supported.
  required final pulumi.Input<
    List<GetJobTemplateTemplateVpcAccessNetworkInterface>
  >
  networkInterfaces,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connector': connector,
      'egress': egress,
      'networkInterfaces':
          pulumi.Input.mapInputValue<
            List<GetJobTemplateTemplateVpcAccessNetworkInterface>,
            List<Map<String, dynamic>>
          >(
            networkInterfaces,
            (value) =>
                pulumi.Input.encodeList<
                  GetJobTemplateTemplateVpcAccessNetworkInterface,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connector: pulumi.decodeInput(map['connector'], pulumi.decodeString),
      egress: pulumi.decodeInput(map['egress'], pulumi.decodeString),
      networkInterfaces: pulumi.decodeInput(
        map['networkInterfaces'],
        (value) => pulumi.decodeObjectList(
          value,
          GetJobTemplateTemplateVpcAccessNetworkInterface.fromMap,
        ),
      ),
    );
  }
}
