// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const V2PolicyOrchestratorForOrganizationOrchestratedResourceOsPolicyAssignmentV1PayloadOsPolicyResourceGroupInventoryFilter({
  /// Required. The OS short name
  required final pulumi.Input<String> osShortName,

  /// The OS version
  /// Prefix matches are supported if asterisk(*) is provided as the
  /// last character. For example, to match all versions with a major
  /// version of `7`, specify the following value for this field `7.*`
  /// An empty string matches all OS versions.
  final pulumi.Input<String?>? osVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'osShortName': osShortName,
      'osVersion': ?osVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      osShortName: pulumi.decodeInput(map['osShortName'], pulumi.decodeString),
      osVersion: pulumi.decodeOptionalInput(
        map['osVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
