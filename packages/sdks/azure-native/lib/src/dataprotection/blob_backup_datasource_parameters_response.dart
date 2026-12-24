// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Parameters to be used during configuration of backup of blobs
class const BlobBackupDatasourceParametersResponse({
  /// List of containers to be backed up during configuration of backup of blobs
  required final pulumi.Input<List<String>> containersList,

  /// Type of the specific object - used for deserializing
  /// Expected value is 'BlobBackupDatasourceParameters'.
  required final pulumi.Input<String> objectType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containersList': containersList,
      'objectType': objectType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containersList: pulumi.decodeInput(
        map['containersList'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      objectType: pulumi.decodeInput(map['objectType'], pulumi.decodeString),
    );
  }
}
