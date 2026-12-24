// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterStorageResourceConfigExistingLustre({
  /// Name of the Managed Lustre instance to import, in the format
  /// `projects/{project}/locations/{location}/instances/{instance}`
  required final pulumi.Input<String> lustre,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'lustre': lustre};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(lustre: pulumi.decodeInput(map['lustre'], pulumi.decodeString));
  }
}
