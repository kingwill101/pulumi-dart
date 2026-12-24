// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'release_properties.dart';

/// The properties of an operating system.
class const OsProperties({
  /// Specify the referenced Test Base Custom Image Id if available.
  final pulumi.Input<String?>? customImageId,

  /// The name of the OS.
  final pulumi.Input<String?>? osName,

  /// The properties of the OS release.
  final pulumi.Input<ReleaseProperties?>? releaseProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customImageId': ?customImageId,
      'osName': ?osName,
      'releaseProperties':
          ?pulumi.Input.mapOptionalInputValue<
            ReleaseProperties,
            Map<String, dynamic>
          >(releaseProperties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customImageId: pulumi.decodeOptionalInput(
        map['customImageId'],
        pulumi.decodeString,
      ),
      osName: pulumi.decodeOptionalInput(map['osName'], pulumi.decodeString),
      releaseProperties: pulumi.decodeOptionalObjectInput(
        map['releaseProperties'],
        ReleaseProperties.fromMap,
      ),
    );
  }
}
