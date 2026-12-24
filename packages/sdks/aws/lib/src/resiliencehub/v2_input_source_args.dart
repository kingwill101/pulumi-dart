// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'v2_input_source_resource_configuration.dart';

/// {@template pulumi_resiliencehub_v2_input_source_v2_input_source_args_doc}
/// The set of arguments for V2InputSource.
/// {@endtemplate}
/// {@macro pulumi_resiliencehub_v2_input_source_v2_input_source_args_doc}
class const V2InputSourceArgs({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Resource configuration for an input source. See `resourceConfiguration` Block below.
  required final pulumi.Input<V2InputSourceResourceConfiguration>
  resourceConfiguration,

  /// ARN of the service this input source belongs to.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> serviceArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'resourceConfiguration':
          pulumi.Input.mapInputValue<
            V2InputSourceResourceConfiguration,
            Map<String, dynamic>
          >(resourceConfiguration, (value) => value.toMap()),
      'serviceArn': serviceArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceConfiguration: pulumi.decodeObjectInput(
        map['resourceConfiguration'],
        V2InputSourceResourceConfiguration.fromMap,
      ),
      serviceArn: pulumi.decodeInput(map['serviceArn'], pulumi.decodeString),
    );
  }
}
