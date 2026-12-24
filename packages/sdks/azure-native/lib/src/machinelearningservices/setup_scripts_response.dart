// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scripts_to_execute_response.dart';

/// Details of customized scripts to execute for setting up the cluster.
class const SetupScriptsResponse({
  /// Customized setup scripts
  final pulumi.Input<ScriptsToExecuteResponse?>? scripts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'scripts':
          ?pulumi.Input.mapOptionalInputValue<
            ScriptsToExecuteResponse,
            Map<String, dynamic>
          >(scripts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      scripts: pulumi.decodeOptionalObjectInput(
        map['scripts'],
        ScriptsToExecuteResponse.fromMap,
      ),
    );
  }
}
