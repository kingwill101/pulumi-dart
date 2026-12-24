// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FrameworkDeploymentTargetResourceConfigTargetResourceCreationConfigProjectCreationConfig({
  /// Billing account id to be used for the project.
  required final pulumi.Input<String> billingAccountId,

  /// organizations/{org} or folders/{folder}
  required final pulumi.Input<String> parent,

  /// Display name of the project to be created.
  required final pulumi.Input<String> projectDisplayName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'billingAccountId': billingAccountId,
      'parent': parent,
      'projectDisplayName': projectDisplayName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      billingAccountId: pulumi.decodeInput(
        map['billingAccountId'],
        pulumi.decodeString,
      ),
      parent: pulumi.decodeInput(map['parent'], pulumi.decodeString),
      projectDisplayName: pulumi.decodeInput(
        map['projectDisplayName'],
        pulumi.decodeString,
      ),
    );
  }
}
