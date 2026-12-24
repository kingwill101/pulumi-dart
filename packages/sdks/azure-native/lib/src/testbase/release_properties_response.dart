// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties of an operating system release.
class const ReleasePropertiesResponse({
  /// The build number of the OS release.
  final pulumi.Input<String?>? buildNumber,

  /// The build revision of the OS release.
  final pulumi.Input<String?>? buildRevision,

  /// The name of the OS release.
  final pulumi.Input<String?>? releaseName,

  /// The release version date of the OS release.
  final pulumi.Input<String?>? releaseVersionDate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'buildNumber': ?buildNumber,
      'buildRevision': ?buildRevision,
      'releaseName': ?releaseName,
      'releaseVersionDate': ?releaseVersionDate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      buildNumber: pulumi.decodeOptionalInput(
        map['buildNumber'],
        pulumi.decodeString,
      ),
      buildRevision: pulumi.decodeOptionalInput(
        map['buildRevision'],
        pulumi.decodeString,
      ),
      releaseName: pulumi.decodeOptionalInput(
        map['releaseName'],
        pulumi.decodeString,
      ),
      releaseVersionDate: pulumi.decodeOptionalInput(
        map['releaseVersionDate'],
        pulumi.decodeString,
      ),
    );
  }
}
