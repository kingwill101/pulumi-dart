// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A test of an android application that explores the application on a virtual or physical Android device, finding culprits and crashes as it goes.
class const AndroidRoboTest({
  /// The initial activity that should be used to start the app. Optional
  final pulumi.Input<String?>? appInitialActivity,

  /// The java package for the bootstrap. Optional
  final pulumi.Input<String?>? bootstrapPackageId,

  /// The runner class for the bootstrap. Optional
  final pulumi.Input<String?>? bootstrapRunnerClass,

  /// The max depth of the traversal stack Robo can explore. Optional
  final pulumi.Input<int?>? maxDepth,

  /// The max number of steps/actions Robo can execute. Default is no limit (0). Optional
  final pulumi.Input<int?>? maxSteps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appInitialActivity': ?appInitialActivity,
      'bootstrapPackageId': ?bootstrapPackageId,
      'bootstrapRunnerClass': ?bootstrapRunnerClass,
      'maxDepth': ?maxDepth,
      'maxSteps': ?maxSteps,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appInitialActivity: pulumi.decodeOptionalInput(
        map['appInitialActivity'],
        pulumi.decodeString,
      ),
      bootstrapPackageId: pulumi.decodeOptionalInput(
        map['bootstrapPackageId'],
        pulumi.decodeString,
      ),
      bootstrapRunnerClass: pulumi.decodeOptionalInput(
        map['bootstrapRunnerClass'],
        pulumi.decodeString,
      ),
      maxDepth: pulumi.decodeOptionalInput(map['maxDepth'], pulumi.decodeInt),
      maxSteps: pulumi.decodeOptionalInput(map['maxSteps'], pulumi.decodeInt),
    );
  }
}
