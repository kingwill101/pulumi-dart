// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// WorkspaceHub's configuration object.
class const WorkspaceHubConfigResponse({
  final pulumi.Input<List<String>?>? additionalWorkspaceStorageAccounts,
  final pulumi.Input<String?>? defaultWorkspaceResourceGroup,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalWorkspaceStorageAccounts': ?additionalWorkspaceStorageAccounts,
      'defaultWorkspaceResourceGroup': ?defaultWorkspaceResourceGroup,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalWorkspaceStorageAccounts: pulumi.decodeOptionalInput(
        map['additionalWorkspaceStorageAccounts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      defaultWorkspaceResourceGroup: pulumi.decodeOptionalInput(
        map['defaultWorkspaceResourceGroup'],
        pulumi.decodeString,
      ),
    );
  }
}
