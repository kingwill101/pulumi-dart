// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'v2_input_source_resource_configuration.dart';

/// Input properties used for looking up and filtering V2InputSource resources.
class const V2InputSourceState({
  /// Unique identifier of the input source.
  final pulumi.Input<String?>? inputSourceId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Resource configuration for an input source. See `resourceConfiguration` Block below.
  final pulumi.Input<V2InputSourceResourceConfiguration?>?
  resourceConfiguration,

  /// ARN of the service this input source belongs to.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? serviceArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inputSourceId': ?inputSourceId,
      'region': ?region,
      'resourceConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            V2InputSourceResourceConfiguration,
            Map<String, dynamic>
          >(resourceConfiguration, (value) => value.toMap()),
      'serviceArn': ?serviceArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inputSourceId: pulumi.decodeOptionalInput(
        map['inputSourceId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceConfiguration: pulumi.decodeOptionalObjectInput(
        map['resourceConfiguration'],
        V2InputSourceResourceConfiguration.fromMap,
      ),
      serviceArn: pulumi.decodeOptionalInput(
        map['serviceArn'],
        pulumi.decodeString,
      ),
    );
  }
}
