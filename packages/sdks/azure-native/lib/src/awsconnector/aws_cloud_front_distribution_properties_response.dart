// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'distribution_config_response.dart';
import 'tag_response.dart';

/// Definition of awsCloudFrontDistribution
class const AwsCloudFrontDistributionPropertiesResponse({
  /// The distribution's configuration. A distribution configuration.
  final pulumi.Input<DistributionConfigResponse?>? distributionConfig,

  /// Property domainName
  final pulumi.Input<String?>? domainName,

  /// Property id
  final pulumi.Input<String?>? id,

  /// A complex type that contains zero or more ``Tag`` elements.
  final pulumi.Input<List<TagResponse>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'distributionConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DistributionConfigResponse,
            Map<String, dynamic>
          >(distributionConfig, (value) => value.toMap()),
      'domainName': ?domainName,
      'id': ?id,
      'tags':
          ?pulumi.Input.mapOptionalInputValue<
            List<TagResponse>,
            List<Map<String, dynamic>>
          >(
            tags,
            (value) =>
                pulumi.Input.encodeList<TagResponse, Map<String, dynamic>>(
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
        DistributionConfigResponse.fromMap,
      ),
      domainName: pulumi.decodeOptionalInput(
        map['domainName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeObjectList(value, TagResponse.fromMap),
      ),
    );
  }
}
