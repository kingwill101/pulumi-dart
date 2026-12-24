// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Provides details of the entity that created/updated the workspace.
class const CreatedByResponse({
  /// The application ID of the application that initiated the creation of the workspace. For example, Azure Portal.
  required final pulumi.Input<String> applicationId,

  /// The Object ID that created the workspace.
  required final pulumi.Input<String> oid,

  /// The Personal Object ID corresponding to the object ID above
  required final pulumi.Input<String> puid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationId': applicationId,
      'oid': oid,
      'puid': puid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationId: pulumi.decodeInput(
        map['applicationId'],
        pulumi.decodeString,
      ),
      oid: pulumi.decodeInput(map['oid'], pulumi.decodeString),
      puid: pulumi.decodeInput(map['puid'], pulumi.decodeString),
    );
  }
}
