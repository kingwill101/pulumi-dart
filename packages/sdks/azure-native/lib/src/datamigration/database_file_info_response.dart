// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Database file specific information
class const DatabaseFileInfoResponse({
  /// Name of the database
  final pulumi.Input<String?>? databaseName,

  /// Database file type
  final pulumi.Input<String?>? fileType,

  /// Unique identifier for database file
  final pulumi.Input<String?>? id,

  /// Logical name of the file
  final pulumi.Input<String?>? logicalName,

  /// Operating-system full path of the file
  final pulumi.Input<String?>? physicalFullName,

  /// Suggested full path of the file for restoring
  final pulumi.Input<String?>? restoreFullName,

  /// Size of the file in megabytes
  final pulumi.Input<double?>? sizeMB,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseName': ?databaseName,
      'fileType': ?fileType,
      'id': ?id,
      'logicalName': ?logicalName,
      'physicalFullName': ?physicalFullName,
      'restoreFullName': ?restoreFullName,
      'sizeMB': ?sizeMB,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseName: pulumi.decodeOptionalInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      fileType: pulumi.decodeOptionalInput(
        map['fileType'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      logicalName: pulumi.decodeOptionalInput(
        map['logicalName'],
        pulumi.decodeString,
      ),
      physicalFullName: pulumi.decodeOptionalInput(
        map['physicalFullName'],
        pulumi.decodeString,
      ),
      restoreFullName: pulumi.decodeOptionalInput(
        map['restoreFullName'],
        pulumi.decodeString,
      ),
      sizeMB: pulumi.decodeOptionalInput(map['sizeMB'], pulumi.decodeNumber),
    );
  }
}
