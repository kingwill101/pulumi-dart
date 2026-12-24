// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PagesProjectCanonicalDeploymentBuildConfig({
  /// Enable build caching for the project.
  final pulumi.Input<bool?>? buildCaching,

  /// Command used to build project.
  final pulumi.Input<String?>? buildCommand,

  /// Assets output directory of the build.
  final pulumi.Input<String?>? destinationDir,

  /// Directory to run the command.
  final pulumi.Input<String?>? rootDir,

  /// The classifying tag for analytics.
  final pulumi.Input<String?>? webAnalyticsTag,

  /// The auth token for analytics.
  final pulumi.Input<String?>? webAnalyticsToken,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'buildCaching': ?buildCaching,
      'buildCommand': ?buildCommand,
      'destinationDir': ?destinationDir,
      'rootDir': ?rootDir,
      'webAnalyticsTag': ?webAnalyticsTag,
      'webAnalyticsToken': ?webAnalyticsToken,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      buildCaching: pulumi.decodeOptionalInput(
        map['buildCaching'],
        pulumi.decodeBool,
      ),
      buildCommand: pulumi.decodeOptionalInput(
        map['buildCommand'],
        pulumi.decodeString,
      ),
      destinationDir: pulumi.decodeOptionalInput(
        map['destinationDir'],
        pulumi.decodeString,
      ),
      rootDir: pulumi.decodeOptionalInput(map['rootDir'], pulumi.decodeString),
      webAnalyticsTag: pulumi.decodeOptionalInput(
        map['webAnalyticsTag'],
        pulumi.decodeString,
      ),
      webAnalyticsToken: pulumi.decodeOptionalInput(
        map['webAnalyticsToken'],
        pulumi.decodeString,
      ),
    );
  }
}
