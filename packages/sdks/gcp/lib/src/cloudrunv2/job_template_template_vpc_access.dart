// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_template_template_vpc_access_network_interface.dart';

class const JobTemplateTemplateVpcAccess({
  /// VPC Access connector name. Format: projects/{project}/locations/{location}/connectors/{connector}, where {project} can be project id or number.
  final pulumi.Input<String?>? connector,

  /// Traffic VPC egress settings.
  /// Possible values are: `ALL_TRAFFIC`, `PRIVATE_RANGES_ONLY`.
  final pulumi.Input<String?>? egress,

  /// Direct VPC egress settings. Currently only single network interface is supported.
  /// Structure is documented below.
  final pulumi.Input<List<JobTemplateTemplateVpcAccessNetworkInterface>?>?
  networkInterfaces,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connector': ?connector,
      'egress': ?egress,
      'networkInterfaces':
          ?pulumi.Input.mapOptionalInputValue<
            List<JobTemplateTemplateVpcAccessNetworkInterface>,
            List<Map<String, dynamic>>
          >(
            networkInterfaces,
            (value) =>
                pulumi.Input.encodeList<
                  JobTemplateTemplateVpcAccessNetworkInterface,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connector: pulumi.decodeOptionalInput(
        map['connector'],
        pulumi.decodeString,
      ),
      egress: pulumi.decodeOptionalInput(map['egress'], pulumi.decodeString),
      networkInterfaces: pulumi.decodeOptionalInput(
        map['networkInterfaces'],
        (value) => pulumi.decodeObjectList(
          value,
          JobTemplateTemplateVpcAccessNetworkInterface.fromMap,
        ),
      ),
    );
  }
}
