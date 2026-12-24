// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_security_list_git_lab_group_available_args_doc}
/// Arguments for listGitLabGroupAvailable.
/// {@endtemplate}
/// {@macro pulumi_security_list_git_lab_group_available_args_doc}
class const ListGitLabGroupAvailableArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The security connector name.
  required final pulumi.Input<String> securityConnectorName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'securityConnectorName': securityConnectorName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      securityConnectorName: pulumi.decodeInput(
        map['securityConnectorName'],
        pulumi.decodeString,
      ),
    );
  }
}
