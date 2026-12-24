// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Information of the backup file
class const BackupFileInfoResponse({
  /// Sequence number of the backup file in the backup set
  final pulumi.Input<int?>? familySequenceNumber,

  /// Location of the backup file in shared folder
  final pulumi.Input<String?>? fileLocation,

  /// Status of the backup file during migration
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'familySequenceNumber': ?familySequenceNumber,
      'fileLocation': ?fileLocation,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      familySequenceNumber: pulumi.decodeOptionalInput(
        map['familySequenceNumber'],
        pulumi.decodeInt,
      ),
      fileLocation: pulumi.decodeOptionalInput(
        map['fileLocation'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
