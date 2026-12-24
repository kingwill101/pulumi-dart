// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FleetRuntimeConfigurationServerProcess({
  /// Number of server processes using this configuration to run concurrently on an instance.
  required final pulumi.Input<int> concurrentExecutions,

  /// Location of the server executable in a game build. All game builds are installed on instances at the root : for Windows instances `C:\game`, and for Linux instances `/local/game`.
  required final pulumi.Input<String> launchPath,

  /// Optional list of parameters to pass to the server executable on launch.
  final pulumi.Input<String?>? parameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'concurrentExecutions': concurrentExecutions,
      'launchPath': launchPath,
      'parameters': ?parameters,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      concurrentExecutions: pulumi.decodeInput(
        map['concurrentExecutions'],
        pulumi.decodeInt,
      ),
      launchPath: pulumi.decodeInput(map['launchPath'], pulumi.decodeString),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        pulumi.decodeString,
      ),
    );
  }
}
