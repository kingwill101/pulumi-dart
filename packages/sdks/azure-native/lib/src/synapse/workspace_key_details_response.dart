// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Details of the customer managed key associated with the workspace
class const WorkspaceKeyDetailsResponse({
  /// Workspace Key sub-resource key vault url
  final pulumi.Input<String?>? keyVaultUrl,

  /// Workspace Key sub-resource name
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'keyVaultUrl': ?keyVaultUrl, 'name': ?name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyVaultUrl: pulumi.decodeOptionalInput(
        map['keyVaultUrl'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
