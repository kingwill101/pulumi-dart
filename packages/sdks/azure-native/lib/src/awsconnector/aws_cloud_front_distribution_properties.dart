// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'distribution_config.dart';
import 'tag.dart';

/// Definition of awsCloudFrontDistribution
class const AwsCloudFrontDistributionProperties({
  /// The distribution's configuration. A distribution configuration.
  final pulumi.Input<DistributionConfig?>? distributionConfig,

  /// Property domainName
  final pulumi.Input<String?>? domainName,

  /// Property id
  final pulumi.Input<String?>? id,

  /// A complex type that contains zero or more ``Tag`` elements.
  final pulumi.Input<List<Tag>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'distributionConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DistributionConfig,
            Map<String, dynamic>
          >(distributionConfig, (value) => value.toMap()),
      'domainName': ?domainName,
      'id': ?id,
      'tags':
          ?pulumi.Input.mapOptionalInputValue<
            List<Tag>,
            List<Map<String, dynamic>>
          >(
            tags,
            (value) => pulumi.Input.encodeList<Tag, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      distributionConfig: pulumi.decodeOptionalObjectInput(
        map['distributionConfig'],
        DistributionConfig.fromMap,
      ),
      domainName: pulumi.decodeOptionalInput(
        map['domainName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeObjectList(value, Tag.fromMap),
      ),
    );
  }
}
