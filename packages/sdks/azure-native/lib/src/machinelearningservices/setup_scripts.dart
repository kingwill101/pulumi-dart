// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scripts_to_execute.dart';

/// Details of customized scripts to execute for setting up the cluster.
class const SetupScripts({
  /// Customized setup scripts
  final pulumi.Input<ScriptsToExecute?>? scripts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'scripts':
          ?pulumi.Input.mapOptionalInputValue<
            ScriptsToExecute,
            Map<String, dynamic>
          >(scripts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      scripts: pulumi.decodeOptionalObjectInput(
        map['scripts'],
        ScriptsToExecute.fromMap,
      ),
    );
  }
}
