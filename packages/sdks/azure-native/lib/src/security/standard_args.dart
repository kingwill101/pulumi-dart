// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'standard_component_properties.dart';
import 'standard_supported_clouds.dart';

/// {@template pulumi_security_standard_args_doc}
/// The set of arguments for Standard.
/// {@endtemplate}
/// {@macro pulumi_security_standard_args_doc}
class const StandardArgs({
  /// category of the standard provided
  final pulumi.Input<String?>? category,

  /// List of component objects containing component unique keys (such as assessment keys) to apply to standard scope.  Currently only supports assessment keys.
  final pulumi.Input<List<StandardComponentProperties>?>? components,

  /// description of the standard
  final pulumi.Input<String?>? description,

  /// display name of the standard, equivalent to the standardId
  final pulumi.Input<String?>? displayName,

  /// Kind of the resource
  final pulumi.Input<String?>? kind,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The Security Standard key - unique key for the standard type
  final pulumi.Input<String?>? standardId,

  /// List of all standard supported clouds.
  final pulumi.Input<List<StandardSupportedClouds>?>? supportedClouds,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'category': ?category,
      'components':
          ?pulumi.Input.mapOptionalInputValue<
            List<StandardComponentProperties>,
            List<Map<String, dynamic>>
          >(
            components,
            (value) =>
                pulumi.Input.encodeList<
                  StandardComponentProperties,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'displayName': ?displayName,
      'kind': ?kind,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'standardId': ?standardId,
      'supportedClouds':
          ?pulumi.Input.mapOptionalInputValue<
            List<StandardSupportedClouds>,
            List<String>
          >(
            supportedClouds,
            (value) => pulumi.Input.encodeList<StandardSupportedClouds, String>(
              value,
              (value) => value.wireValue,
            ),
          ),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      category: pulumi.decodeOptionalInput(
        map['category'],
        pulumi.decodeString,
      ),
      components: pulumi.decodeOptionalInput(
        map['components'],
        (value) =>
            pulumi.decodeObjectList(value, StandardComponentProperties.fromMap),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      standardId: pulumi.decodeOptionalInput(
        map['standardId'],
        pulumi.decodeString,
      ),
      supportedClouds: pulumi.decodeOptionalInput(
        map['supportedClouds'],
        (value) =>
            pulumi.decodeEnumList(value, StandardSupportedClouds.fromValue),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
