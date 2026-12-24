// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering WorkersScriptSubdomain resources.
class const WorkersScriptSubdomainState({
  /// Identifier.
  final pulumi.Input<String?>? accountId,

  /// Whether the Worker should be available on the workers.dev subdomain.
  final pulumi.Input<bool?>? enabled,

  /// Whether the Worker's Preview URLs should be available on the workers.dev subdomain.
  final pulumi.Input<bool?>? previewsEnabled,

  /// Name of the script.
  final pulumi.Input<String?>? scriptName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'enabled': ?enabled,
      'previewsEnabled': ?previewsEnabled,
      'scriptName': ?scriptName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      previewsEnabled: pulumi.decodeOptionalInput(
        map['previewsEnabled'],
        pulumi.decodeBool,
      ),
      scriptName: pulumi.decodeOptionalInput(
        map['scriptName'],
        pulumi.decodeString,
      ),
    );
  }
}
