// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'script_reference_response.dart';

/// Customized setup scripts
class const ScriptsToExecuteResponse({
  /// Script that's run only once during provision of the compute.
  final pulumi.Input<ScriptReferenceResponse?>? creationScript,

  /// Script that's run every time the machine starts.
  final pulumi.Input<ScriptReferenceResponse?>? startupScript,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'creationScript':
          ?pulumi.Input.mapOptionalInputValue<
            ScriptReferenceResponse,
            Map<String, dynamic>
          >(creationScript, (value) => value.toMap()),
      'startupScript':
          ?pulumi.Input.mapOptionalInputValue<
            ScriptReferenceResponse,
            Map<String, dynamic>
          >(startupScript, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      creationScript: pulumi.decodeOptionalObjectInput(
        map['creationScript'],
        ScriptReferenceResponse.fromMap,
      ),
      startupScript: pulumi.decodeOptionalObjectInput(
        map['startupScript'],
        ScriptReferenceResponse.fromMap,
      ),
    );
  }
}
