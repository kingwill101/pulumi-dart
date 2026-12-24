// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Admins are owners of a Task, and have all permissions on a particular task identified by the task name. By default, Eventbus periodically scans all task metadata and syncs (adds) any new admins defined here to Zanzibar.
class const EnterpriseCrmEventbusProtoTaskMetadataAdminResponse({
  required final pulumi.Input<String> googleGroupEmail,
  required final pulumi.Input<String> userEmail,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'googleGroupEmail': googleGroupEmail,
      'userEmail': userEmail,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      googleGroupEmail: pulumi.decodeInput(
        map['googleGroupEmail'],
        pulumi.decodeString,
      ),
      userEmail: pulumi.decodeInput(map['userEmail'], pulumi.decodeString),
    );
  }
}
