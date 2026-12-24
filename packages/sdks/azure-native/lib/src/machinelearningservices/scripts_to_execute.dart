// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'script_reference.dart';

/// Customized setup scripts
class const ScriptsToExecute({
  /// Script that's run only once during provision of the compute.
  final pulumi.Input<ScriptReference?>? creationScript,

  /// Script that's run every time the machine starts.
  final pulumi.Input<ScriptReference?>? startupScript,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'creationScript':
          ?pulumi.Input.mapOptionalInputValue<
            ScriptReference,
            Map<String, dynamic>
          >(creationScript, (value) => value.toMap()),
      'startupScript':
          ?pulumi.Input.mapOptionalInputValue<
            ScriptReference,
            Map<String, dynamic>
          >(startupScript, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      creationScript: pulumi.decodeOptionalObjectInput(
        map['creationScript'],
        ScriptReference.fromMap,
      ),
      startupScript: pulumi.decodeOptionalObjectInput(
        map['startupScript'],
        ScriptReference.fromMap,
      ),
    );
  }
}
