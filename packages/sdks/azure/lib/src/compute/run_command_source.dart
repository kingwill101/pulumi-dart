// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'run_command_source_script_uri_managed_identity.dart';

class const RunCommandSource({
  final pulumi.Input<String?>? commandId,
  final pulumi.Input<String?>? script,
  final pulumi.Input<String?>? scriptUri,

  /// A `scriptUriManagedIdentity` block as defined above.
  final pulumi.Input<RunCommandSourceScriptUriManagedIdentity?>?
  scriptUriManagedIdentity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'commandId': ?commandId,
      'script': ?script,
      'scriptUri': ?scriptUri,
      'scriptUriManagedIdentity':
          ?pulumi.Input.mapOptionalInputValue<
            RunCommandSourceScriptUriManagedIdentity,
            Map<String, dynamic>
          >(scriptUriManagedIdentity, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      commandId: pulumi.decodeOptionalInput(
        map['commandId'],
        pulumi.decodeString,
      ),
      script: pulumi.decodeOptionalInput(map['script'], pulumi.decodeString),
      scriptUri: pulumi.decodeOptionalInput(
        map['scriptUri'],
        pulumi.decodeString,
      ),
      scriptUriManagedIdentity: pulumi.decodeOptionalObjectInput(
        map['scriptUriManagedIdentity'],
        RunCommandSourceScriptUriManagedIdentity.fromMap,
      ),
    );
  }
}
