// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_spec.dart';
import 'tag.dart';

/// Definition of awsSageMakerApp
class const AwsSageMakerAppProperties({
  /// The Amazon Resource Name (ARN) of the app.
  final pulumi.Input<String?>? appArn,

  /// The name of the app.
  final pulumi.Input<String?>? appName,

  /// The type of app.
  final pulumi.Input<dynamic>? appType,

  /// The domain ID.
  final pulumi.Input<String?>? domainId,

  /// The instance type and the Amazon Resource Name (ARN) of the SageMaker image created on the instance.
  final pulumi.Input<ResourceSpec?>? resourceSpec,

  /// A list of tags to apply to the app.
  final pulumi.Input<List<Tag>?>? tags,

  /// The user profile name.
  final pulumi.Input<String?>? userProfileName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appArn': ?appArn,
      'appName': ?appName,
      'appType': ?appType,
      'domainId': ?domainId,
      'resourceSpec':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceSpec,
            Map<String, dynamic>
          >(resourceSpec, (value) => value.toMap()),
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
      'userProfileName': ?userProfileName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appArn: pulumi.decodeOptionalInput(map['appArn'], pulumi.decodeString),
      appName: pulumi.decodeOptionalInput(map['appName'], pulumi.decodeString),
      appType: pulumi.decodeOptionalInput(map['appType'], (value) => value),
      domainId: pulumi.decodeOptionalInput(
        map['domainId'],
        pulumi.decodeString,
      ),
      resourceSpec: pulumi.decodeOptionalObjectInput(
        map['resourceSpec'],
        ResourceSpec.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeObjectList(value, Tag.fromMap),
      ),
      userProfileName: pulumi.decodeOptionalInput(
        map['userProfileName'],
        pulumi.decodeString,
      ),
    );
  }
}
