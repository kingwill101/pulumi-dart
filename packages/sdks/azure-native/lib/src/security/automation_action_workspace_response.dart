// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The Log Analytics Workspace to which event data will be exported. Security alerts data will reside in the 'SecurityAlert' table and the assessments data will reside in the 'SecurityRecommendation' table (under the 'Security'/'SecurityCenterFree' solutions). Note that in order to view the data in the workspace, the Security Center Log Analytics free/standard solution needs to be enabled on that workspace. To learn more about Microsoft Defender for Cloud continuous export capabilities, visit https://aka.ms/ASCExportLearnMore
class const AutomationActionWorkspaceResponse({
  /// Enum. Indicates the action type.
  /// Expected value is 'Workspace'.
  required final pulumi.Input<String> actionType,

  /// The fully qualified Log Analytics Workspace Azure Resource ID.
  final pulumi.Input<String?>? workspaceResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionType': actionType,
      'workspaceResourceId': ?workspaceResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionType: pulumi.decodeInput(map['actionType'], pulumi.decodeString),
      workspaceResourceId: pulumi.decodeOptionalInput(
        map['workspaceResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
