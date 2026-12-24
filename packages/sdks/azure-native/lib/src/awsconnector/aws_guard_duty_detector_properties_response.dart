// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cfndata_source_configurations_response.dart';
import 'cfnfeature_configuration_response.dart';
import 'tag_item_response.dart';

/// Definition of awsGuardDutyDetector
class const AwsGuardDutyDetectorPropertiesResponse({
  /// Property dataSources
  final pulumi.Input<CFNDataSourceConfigurationsResponse?>? dataSources,

  /// Property enable
  final pulumi.Input<bool?>? enable,

  /// Property features
  final pulumi.Input<List<CFNFeatureConfigurationResponse>?>? features,

  /// Property findingPublishingFrequency
  final pulumi.Input<String?>? findingPublishingFrequency,

  /// Property id
  final pulumi.Input<String?>? id,

  /// Property tags
  final pulumi.Input<List<TagItemResponse>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataSources':
          ?pulumi.Input.mapOptionalInputValue<
            CFNDataSourceConfigurationsResponse,
            Map<String, dynamic>
          >(dataSources, (value) => value.toMap()),
      'enable': ?enable,
      'features':
          ?pulumi.Input.mapOptionalInputValue<
            List<CFNFeatureConfigurationResponse>,
            List<Map<String, dynamic>>
          >(
            features,
            (value) =>
                pulumi.Input.encodeList<
                  CFNFeatureConfigurationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'findingPublishingFrequency': ?findingPublishingFrequency,
      'id': ?id,
      'tags':
          ?pulumi.Input.mapOptionalInputValue<
            List<TagItemResponse>,
            List<Map<String, dynamic>>
          >(
            tags,
            (value) =>
                pulumi.Input.encodeList<TagItemResponse, Map<String, dynamic>>(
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
        CFNDataSourceConfigurationsResponse.fromMap,
      ),
      enable: pulumi.decodeOptionalInput(map['enable'], pulumi.decodeBool),
      features: pulumi.decodeOptionalInput(
        map['features'],
        (value) => pulumi.decodeObjectList(
          value,
          CFNFeatureConfigurationResponse.fromMap,
        ),
      ),
      findingPublishingFrequency: pulumi.decodeOptionalInput(
        map['findingPublishingFrequency'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeObjectList(value, TagItemResponse.fromMap),
      ),
    );
  }
}
