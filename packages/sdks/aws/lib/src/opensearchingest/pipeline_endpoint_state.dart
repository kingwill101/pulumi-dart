// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pipeline_endpoint_timeouts.dart';
import 'pipeline_endpoint_vpc_options.dart';

/// Input properties used for looking up and filtering PipelineEndpoint resources.
class const PipelineEndpointState({
  /// ARN of the pipeline to create the endpoint for.
  final pulumi.Input<String?>? pipelineArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Status of the endpoint.
  final pulumi.Input<String?>? status,
  final pulumi.Input<PipelineEndpointTimeouts?>? timeouts,

  /// ID of the VPC. Derived from `subnetIds`.
  final pulumi.Input<String?>? vpcId,

  /// VPC options for the pipeline endpoint. See `vpcOptions` Block below.
  ///
  /// The following arguments are optional:
  final pulumi.Input<PipelineEndpointVpcOptions?>? vpcOptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'pipelineArn': ?pipelineArn,
      'region': ?region,
      'status': ?status,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            PipelineEndpointTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'vpcId': ?vpcId,
      'vpcOptions':
          ?pulumi.Input.mapOptionalInputValue<
            PipelineEndpointVpcOptions,
            Map<String, dynamic>
          >(vpcOptions, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pipelineArn: pulumi.decodeOptionalInput(
        map['pipelineArn'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        PipelineEndpointTimeouts.fromMap,
      ),
      vpcId: pulumi.decodeOptionalInput(map['vpcId'], pulumi.decodeString),
      vpcOptions: pulumi.decodeOptionalObjectInput(
        map['vpcOptions'],
        PipelineEndpointVpcOptions.fromMap,
      ),
    );
  }
}
