// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'source_api_association_source_api_association_config.dart';
import 'source_api_association_timeouts.dart';

/// Input properties used for looking up and filtering SourceApiAssociation resources.
class const SourceApiAssociationState({
  /// ARN of the Source API Association.
  final pulumi.Input<String?>? arn,

  /// ID of the Source API Association.
  final pulumi.Input<String?>? associationId,

  /// Description of the source API being merged.
  final pulumi.Input<String?>? description,

  /// ARN of the merged API. One of `mergedApiArn` or `mergedApiId` must be specified.
  final pulumi.Input<String?>? mergedApiArn,

  /// ID of the merged API. One of `mergedApiArn` or `mergedApiId` must be specified.
  final pulumi.Input<String?>? mergedApiId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the source API. One of `sourceApiArn` or `sourceApiId` must be specified.
  final pulumi.Input<String?>? sourceApiArn,

  /// Source API Association configuration. See `sourceApiAssociationConfig` Block for details.
  final pulumi.Input<List<SourceApiAssociationSourceApiAssociationConfig>?>?
  sourceApiAssociationConfigs,

  /// ID of the source API. One of `sourceApiArn` or `sourceApiId` must be specified.
  final pulumi.Input<String?>? sourceApiId,
  final pulumi.Input<SourceApiAssociationTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'associationId': ?associationId,
      'description': ?description,
      'mergedApiArn': ?mergedApiArn,
      'mergedApiId': ?mergedApiId,
      'region': ?region,
      'sourceApiArn': ?sourceApiArn,
      'sourceApiAssociationConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<SourceApiAssociationSourceApiAssociationConfig>,
            List<Map<String, dynamic>>
          >(
            sourceApiAssociationConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  SourceApiAssociationSourceApiAssociationConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sourceApiId': ?sourceApiId,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            SourceApiAssociationTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      associationId: pulumi.decodeOptionalInput(
        map['associationId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      mergedApiArn: pulumi.decodeOptionalInput(
        map['mergedApiArn'],
        pulumi.decodeString,
      ),
      mergedApiId: pulumi.decodeOptionalInput(
        map['mergedApiId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      sourceApiArn: pulumi.decodeOptionalInput(
        map['sourceApiArn'],
        pulumi.decodeString,
      ),
      sourceApiAssociationConfigs: pulumi.decodeOptionalInput(
        map['sourceApiAssociationConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          SourceApiAssociationSourceApiAssociationConfig.fromMap,
        ),
      ),
      sourceApiId: pulumi.decodeOptionalInput(
        map['sourceApiId'],
        pulumi.decodeString,
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        SourceApiAssociationTimeouts.fromMap,
      ),
    );
  }
}
