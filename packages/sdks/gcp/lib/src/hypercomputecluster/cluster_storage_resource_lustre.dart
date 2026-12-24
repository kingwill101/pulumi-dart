// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterStorageResourceLustre({
  /// Name of the Managed Lustre instance, in the format
  /// 'projects/{project}/locations/{location}/instances/{instance}'
  final pulumi.Input<String?>? lustre,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'lustre': ?lustre};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lustre: pulumi.decodeOptionalInput(map['lustre'], pulumi.decodeString),
    );
  }
}
