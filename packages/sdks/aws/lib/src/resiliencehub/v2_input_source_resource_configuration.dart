// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'v2_input_source_resource_configuration_eks.dart';
import 'v2_input_source_resource_configuration_resource_tag.dart';

class const V2InputSourceResourceConfiguration({
  /// CloudFormation stack ARN.
  final pulumi.Input<String?>? cfnStackArn,

  /// S3 URL.
  final pulumi.Input<String?>? designFileS3Url,

  /// EKS configuration. See `eks` Block below.
  final pulumi.Input<V2InputSourceResourceConfigurationEks?>? eks,

  /// Resource tags used for discovery. See `resourceTag` Block below.
  final pulumi.Input<List<V2InputSourceResourceConfigurationResourceTag>?>?
  resourceTags,

  /// S3 URL.
  final pulumi.Input<String?>? tfStateFileUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cfnStackArn': ?cfnStackArn,
      'designFileS3Url': ?designFileS3Url,
      'eks':
          ?pulumi.Input.mapOptionalInputValue<
            V2InputSourceResourceConfigurationEks,
            Map<String, dynamic>
          >(eks, (value) => value.toMap()),
      'resourceTags':
          ?pulumi.Input.mapOptionalInputValue<
            List<V2InputSourceResourceConfigurationResourceTag>,
            List<Map<String, dynamic>>
          >(
            resourceTags,
            (value) =>
                pulumi.Input.encodeList<
                  V2InputSourceResourceConfigurationResourceTag,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tfStateFileUrl': ?tfStateFileUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cfnStackArn: pulumi.decodeOptionalInput(
        map['cfnStackArn'],
        pulumi.decodeString,
      ),
      designFileS3Url: pulumi.decodeOptionalInput(
        map['designFileS3Url'],
        pulumi.decodeString,
      ),
      eks: pulumi.decodeOptionalObjectInput(
        map['eks'],
        V2InputSourceResourceConfigurationEks.fromMap,
      ),
      resourceTags: pulumi.decodeOptionalInput(
        map['resourceTags'],
        (value) => pulumi.decodeObjectList(
          value,
          V2InputSourceResourceConfigurationResourceTag.fromMap,
        ),
      ),
      tfStateFileUrl: pulumi.decodeOptionalInput(
        map['tfStateFileUrl'],
        pulumi.decodeString,
      ),
    );
  }
}
