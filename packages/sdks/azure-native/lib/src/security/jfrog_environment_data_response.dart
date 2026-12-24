// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The JFrog Artifactory connector environment data
class const JFrogEnvironmentDataResponse({
  /// The type of the environment data.
  /// Expected value is 'JFrogArtifactory'.
  required final pulumi.Input<String> environmentType,

  /// Scan interval in hours (value should be between 1-hour to 24-hours)
  final pulumi.Input<int?>? scanInterval,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'environmentType': environmentType,
      'scanInterval': ?scanInterval,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      environmentType: pulumi.decodeInput(
        map['environmentType'],
        pulumi.decodeString,
      ),
      scanInterval: pulumi.decodeOptionalInput(
        map['scanInterval'],
        pulumi.decodeInt,
      ),
    );
  }
}
