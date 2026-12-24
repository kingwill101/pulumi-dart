// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_image_application.dart';
import 'get_image_image_permission.dart';
import 'get_image_state_change_reason.dart';

/// Result data returned by getImage.
class const GetImageResult({
  /// Application object that contains the following:
  final List<GetImageApplication>? applications,

  /// Version of the AppStream 2.0 agent to use for instances that are launched from this image. Has a maximum length of 100 characters.
  final String? appstreamAgentVersion,

  /// ARN of the application.
  final String? arn,

  /// ARN of the image from which the image was created.
  final String? baseImageArn,

  /// Time at which this image was created.
  final String? createdTime,

  /// Description of image.
  final String? description,

  /// Image name to display.
  final String? displayName,

  /// Name of the image builder that was used to created the private image. If the image is shared then the value is null.
  final String? imageBuilderName,

  /// Whether an image builder can be launched from this image.
  final bool? imageBuilderSupported,

  /// List of objects describing the image permissions containing the following:
  final List<GetImageImagePermission>? imagePermissions,
  final bool? mostRecent,

  /// Name of the application.
  final String? name,
  final String? nameRegex,

  /// Operating system platform of the image. Values will be from: WINDOWS | WINDOWS_SERVER_2016 | WINDOWS_SERVER_2019 | WINDOWS_SERVER_2022 | AMAZON_LINUX2
  final String? platform,

  /// Release date of base image if public. For private images, it is the release date of the base image that it was created from.
  final String? publicBaseImageReleasedDate,
  final String? region,

  /// Current state of image. Image starts in PENDING state which changes to AVAILABLE if creation passes and FAILED if it fails. Values will be from: PENDING | AVAILABLE | FAILED | COPYING | DELETING | CREATING | IMPORTING.
  final String? state,

  /// Reason for the last state change.
  final List<GetImageStateChangeReason>? stateChangeReasons,
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applications': ?switch (applications) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetImageApplication, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'appstreamAgentVersion': ?appstreamAgentVersion,
      'arn': ?arn,
      'baseImageArn': ?baseImageArn,
      'createdTime': ?createdTime,
      'description': ?description,
      'displayName': ?displayName,
      'imageBuilderName': ?imageBuilderName,
      'imageBuilderSupported': ?imageBuilderSupported,
      'imagePermissions': ?switch (imagePermissions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetImageImagePermission,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'mostRecent': ?mostRecent,
      'name': ?name,
      'nameRegex': ?nameRegex,
      'platform': ?platform,
      'publicBaseImageReleasedDate': ?publicBaseImageReleasedDate,
      'region': ?region,
      'state': ?state,
      'stateChangeReasons': ?switch (stateChangeReasons) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetImageStateChangeReason,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applications: pulumi.decodeOptional(
        map['applications'],
        (value) => pulumi.decodeObjectList(value, GetImageApplication.fromMap),
      ),
      appstreamAgentVersion: pulumi.decodeOptional(
        map['appstreamAgentVersion'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      baseImageArn: pulumi.decodeOptional(
        map['baseImageArn'],
        pulumi.decodeString,
      ),
      createdTime: pulumi.decodeOptional(
        map['createdTime'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      imageBuilderName: pulumi.decodeOptional(
        map['imageBuilderName'],
        pulumi.decodeString,
      ),
      imageBuilderSupported: pulumi.decodeOptional(
        map['imageBuilderSupported'],
        pulumi.decodeBool,
      ),
      imagePermissions: pulumi.decodeOptional(
        map['imagePermissions'],
        (value) =>
            pulumi.decodeObjectList(value, GetImageImagePermission.fromMap),
      ),
      mostRecent: pulumi.decodeOptional(map['mostRecent'], pulumi.decodeBool),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nameRegex: pulumi.decodeOptional(map['nameRegex'], pulumi.decodeString),
      platform: pulumi.decodeOptional(map['platform'], pulumi.decodeString),
      publicBaseImageReleasedDate: pulumi.decodeOptional(
        map['publicBaseImageReleasedDate'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      stateChangeReasons: pulumi.decodeOptional(
        map['stateChangeReasons'],
        (value) =>
            pulumi.decodeObjectList(value, GetImageStateChangeReason.fromMap),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
