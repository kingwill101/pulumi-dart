// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataProductAccessGroupDefaultIamRoleConfig({
  /// Default IAM role associated with the access group, such as
  /// `roles/bigquery.dataViewer`.
  required final pulumi.Input<String> role,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'role': role};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(role: pulumi.decodeInput(map['role'], pulumi.decodeString));
  }
}
