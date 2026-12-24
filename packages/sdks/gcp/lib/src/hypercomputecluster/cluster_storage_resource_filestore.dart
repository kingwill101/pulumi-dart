// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterStorageResourceFilestore({
  /// Name of the Filestore instance, in the format
  /// 'projects/{project}/locations/{location}/instances/{instance}'
  final pulumi.Input<String?>? filestore,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'filestore': ?filestore};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filestore: pulumi.decodeOptionalInput(
        map['filestore'],
        pulumi.decodeString,
      ),
    );
  }
}
