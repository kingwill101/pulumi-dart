// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_image_application_icon_s3_location.dart';

class const GetImageApplication({
  /// App block ARN of the application.
  required final pulumi.Input<String> appBlockArn,

  /// ARN of the image being searched for. Cannot be used with `nameRegex` or `name`.
  required final pulumi.Input<String> arn,

  /// Time at which this image was created.
  required final pulumi.Input<String> createdTime,

  /// Description of image.
  required final pulumi.Input<String> description,

  /// Image name to display.
  required final pulumi.Input<String> displayName,

  /// Whether the application is enabled.
  required final pulumi.Input<bool> enabled,

  /// S3 location of the application icon and contains the following:
  required final pulumi.Input<List<GetImageApplicationIconS3Location>>
  iconS3Locations,

  /// URL of the application icon. This URL may be time-limited.
  required final pulumi.Input<String> iconUrl,

  /// List of the instance families of the application.
  required final pulumi.Input<List<String>> instanceFamilies,

  /// Arguments that are passed to the application at its launch.
  required final pulumi.Input<String> launchParameters,

  /// Path to the application's executable in the instance.
  required final pulumi.Input<String> launchPath,

  /// String to string map that contains additional attributes used to describe the application.
  required final pulumi.Input<Map<String, String>> metadata,

  /// Name of the image being searched for. Cannot be used with `nameRegex` or `arn`.
  required final pulumi.Input<String> name,

  /// Array of strings describing the platforms on which the application can run. Values will be from: WINDOWS | WINDOWS_SERVER_2016 | WINDOWS_SERVER_2019 | WINDOWS_SERVER_2022 | AMAZON_LINUX2
  required final pulumi.Input<List<String>> platforms,

  /// Working directory for the application.
  required final pulumi.Input<String> workingDirectory,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appBlockArn': appBlockArn,
      'arn': arn,
      'createdTime': createdTime,
      'description': description,
      'displayName': displayName,
      'enabled': enabled,
      'iconS3Locations':
          pulumi.Input.mapInputValue<
            List<GetImageApplicationIconS3Location>,
            List<Map<String, dynamic>>
          >(
            iconS3Locations,
            (value) =>
                pulumi.Input.encodeList<
                  GetImageApplicationIconS3Location,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'iconUrl': iconUrl,
      'instanceFamilies': instanceFamilies,
      'launchParameters': launchParameters,
      'launchPath': launchPath,
      'metadata': metadata,
      'name': name,
      'platforms': platforms,
      'workingDirectory': workingDirectory,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appBlockArn: pulumi.decodeInput(map['appBlockArn'], pulumi.decodeString),
      arn: pulumi.decodeInput(map['arn'], pulumi.decodeString),
      createdTime: pulumi.decodeInput(map['createdTime'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      iconS3Locations: pulumi.decodeInput(
        map['iconS3Locations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetImageApplicationIconS3Location.fromMap,
        ),
      ),
      iconUrl: pulumi.decodeInput(map['iconUrl'], pulumi.decodeString),
      instanceFamilies: pulumi.decodeInput(
        map['instanceFamilies'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      launchParameters: pulumi.decodeInput(
        map['launchParameters'],
        pulumi.decodeString,
      ),
      launchPath: pulumi.decodeInput(map['launchPath'], pulumi.decodeString),
      metadata: pulumi.decodeInput(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      platforms: pulumi.decodeInput(
        map['platforms'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      workingDirectory: pulumi.decodeInput(
        map['workingDirectory'],
        pulumi.decodeString,
      ),
    );
  }
}
