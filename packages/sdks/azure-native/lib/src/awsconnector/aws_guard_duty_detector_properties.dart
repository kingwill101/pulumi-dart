// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cfndata_source_configurations.dart';
import 'cfnfeature_configuration.dart';
import 'tag_item.dart';

/// Definition of awsGuardDutyDetector
class const AwsGuardDutyDetectorProperties({
  /// Property dataSources
  final pulumi.Input<CFNDataSourceConfigurations?>? dataSources,

  /// Property enable
  final pulumi.Input<bool?>? enable,

  /// Property features
  final pulumi.Input<List<CFNFeatureConfiguration>?>? features,

  /// Property findingPublishingFrequency
  final pulumi.Input<String?>? findingPublishingFrequency,

  /// Property id
  final pulumi.Input<String?>? id,

  /// Property tags
  final pulumi.Input<List<TagItem>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataSources':
          ?pulumi.Input.mapOptionalInputValue<
            CFNDataSourceConfigurations,
            Map<String, dynamic>
          >(dataSources, (value) => value.toMap()),
      'enable': ?enable,
      'features':
          ?pulumi.Input.mapOptionalInputValue<
            List<CFNFeatureConfiguration>,
            List<Map<String, dynamic>>
          >(
            features,
            (value) =>
                pulumi.Input.encodeList<
                  CFNFeatureConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'findingPublishingFrequency': ?findingPublishingFrequency,
      'id': ?id,
      'tags':
          ?pulumi.Input.mapOptionalInputValue<
            List<TagItem>,
            List<Map<String, dynamic>>
          >(
            tags,
            (value) => pulumi.Input.encodeList<TagItem, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataSources: pulumi.decodeOptionalObjectInput(
        map['dataSources'],
        CFNDataSourceConfigurations.fromMap,
      ),
      enable: pulumi.decodeOptionalInput(map['enable'], pulumi.decodeBool),
      features: pulumi.decodeOptionalInput(
        map['features'],
        (value) =>
            pulumi.decodeObjectList(value, CFNFeatureConfiguration.fromMap),
      ),
      findingPublishingFrequency: pulumi.decodeOptionalInput(
        map['findingPublishingFrequency'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeObjectList(value, TagItem.fromMap),
      ),
    );
  }
}
