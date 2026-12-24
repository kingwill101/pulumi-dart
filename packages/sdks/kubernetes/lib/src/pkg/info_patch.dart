// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Info contains versioning information. how we'll want to distribute that information.
class const InfoPatch({
  final pulumi.Input<String?>? buildDate,
  final pulumi.Input<String?>? compiler,

  /// EmulationMajor is the major version of the emulation version
  final pulumi.Input<String?>? emulationMajor,

  /// EmulationMinor is the minor version of the emulation version
  final pulumi.Input<String?>? emulationMinor,
  final pulumi.Input<String?>? gitCommit,
  final pulumi.Input<String?>? gitTreeState,
  final pulumi.Input<String?>? gitVersion,
  final pulumi.Input<String?>? goVersion,

  /// Major is the major version of the binary version
  final pulumi.Input<String?>? major,

  /// MinCompatibilityMajor is the major version of the minimum compatibility version
  final pulumi.Input<String?>? minCompatibilityMajor,

  /// MinCompatibilityMinor is the minor version of the minimum compatibility version
  final pulumi.Input<String?>? minCompatibilityMinor,

  /// Minor is the minor version of the binary version
  final pulumi.Input<String?>? minor,
  final pulumi.Input<String?>? platform,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'buildDate': ?buildDate,
      'compiler': ?compiler,
      'emulationMajor': ?emulationMajor,
      'emulationMinor': ?emulationMinor,
      'gitCommit': ?gitCommit,
      'gitTreeState': ?gitTreeState,
      'gitVersion': ?gitVersion,
      'goVersion': ?goVersion,
      'major': ?major,
      'minCompatibilityMajor': ?minCompatibilityMajor,
      'minCompatibilityMinor': ?minCompatibilityMinor,
      'minor': ?minor,
      'platform': ?platform,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      buildDate: pulumi.decodeOptionalInput(
        map['buildDate'],
        pulumi.decodeString,
      ),
      compiler: pulumi.decodeOptionalInput(
        map['compiler'],
        pulumi.decodeString,
      ),
      emulationMajor: pulumi.decodeOptionalInput(
        map['emulationMajor'],
        pulumi.decodeString,
      ),
      emulationMinor: pulumi.decodeOptionalInput(
        map['emulationMinor'],
        pulumi.decodeString,
      ),
      gitCommit: pulumi.decodeOptionalInput(
        map['gitCommit'],
        pulumi.decodeString,
      ),
      gitTreeState: pulumi.decodeOptionalInput(
        map['gitTreeState'],
        pulumi.decodeString,
      ),
      gitVersion: pulumi.decodeOptionalInput(
        map['gitVersion'],
        pulumi.decodeString,
      ),
      goVersion: pulumi.decodeOptionalInput(
        map['goVersion'],
        pulumi.decodeString,
      ),
      major: pulumi.decodeOptionalInput(map['major'], pulumi.decodeString),
      minCompatibilityMajor: pulumi.decodeOptionalInput(
        map['minCompatibilityMajor'],
        pulumi.decodeString,
      ),
      minCompatibilityMinor: pulumi.decodeOptionalInput(
        map['minCompatibilityMinor'],
        pulumi.decodeString,
      ),
      minor: pulumi.decodeOptionalInput(map['minor'], pulumi.decodeString),
      platform: pulumi.decodeOptionalInput(
        map['platform'],
        pulumi.decodeString,
      ),
    );
  }
}
