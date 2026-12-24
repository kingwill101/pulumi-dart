// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPagesProjectsResultCanonicalDeploymentBuildConfig({
  /// Enable build caching for the project.
  required final pulumi.Input<bool> buildCaching,

  /// Command used to build project.
  required final pulumi.Input<String> buildCommand,

  /// Assets output directory of the build.
  required final pulumi.Input<String> destinationDir,

  /// Directory to run the command.
  required final pulumi.Input<String> rootDir,

  /// The classifying tag for analytics.
  required final pulumi.Input<String> webAnalyticsTag,

  /// The auth token for analytics.
  required final pulumi.Input<String> webAnalyticsToken,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'buildCaching': buildCaching,
      'buildCommand': buildCommand,
      'destinationDir': destinationDir,
      'rootDir': rootDir,
      'webAnalyticsTag': webAnalyticsTag,
      'webAnalyticsToken': webAnalyticsToken,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      buildCaching: pulumi.decodeInput(map['buildCaching'], pulumi.decodeBool),
      buildCommand: pulumi.decodeInput(
        map['buildCommand'],
        pulumi.decodeString,
      ),
      destinationDir: pulumi.decodeInput(
        map['destinationDir'],
        pulumi.decodeString,
      ),
      rootDir: pulumi.decodeInput(map['rootDir'], pulumi.decodeString),
      webAnalyticsTag: pulumi.decodeInput(
        map['webAnalyticsTag'],
        pulumi.decodeString,
      ),
      webAnalyticsToken: pulumi.decodeInput(
        map['webAnalyticsToken'],
        pulumi.decodeString,
      ),
    );
  }
}
