// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterStorageResourceConfigExistingFilestore({
  /// Name of the Filestore instance to import, in the format
  /// `projects/{project}/locations/{location}/instances/{instance}`
  required final pulumi.Input<String> filestore,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'filestore': filestore};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filestore: pulumi.decodeInput(map['filestore'], pulumi.decodeString),
    );
  }
}
