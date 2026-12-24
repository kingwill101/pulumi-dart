// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pipeline_endpoint_timeouts.dart';
import 'pipeline_endpoint_vpc_options.dart';

/// {@template pulumi_opensearchingest_pipeline_endpoint_pipeline_endpoint_args_doc}
/// The set of arguments for PipelineEndpoint.
/// {@endtemplate}
/// {@macro pulumi_opensearchingest_pipeline_endpoint_pipeline_endpoint_args_doc}
class const PipelineEndpointArgs({
  /// ARN of the pipeline to create the endpoint for.
  required final pulumi.Input<String> pipelineArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
  final pulumi.Input<PipelineEndpointTimeouts?>? timeouts,

  /// VPC options for the pipeline endpoint. See `vpcOptions` Block below.
  ///
  /// The following arguments are optional:
  final pulumi.Input<PipelineEndpointVpcOptions?>? vpcOptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'pipelineArn': pipelineArn,
      'region': ?region,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            PipelineEndpointTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'vpcOptions':
          ?pulumi.Input.mapOptionalInputValue<
            PipelineEndpointVpcOptions,
            Map<String, dynamic>
          >(vpcOptions, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pipelineArn: pulumi.decodeInput(map['pipelineArn'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        PipelineEndpointTimeouts.fromMap,
      ),
      vpcOptions: pulumi.decodeOptionalObjectInput(
        map['vpcOptions'],
        PipelineEndpointVpcOptions.fromMap,
      ),
    );
  }
}
