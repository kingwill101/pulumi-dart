// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Detailed status of collection migration.
class const MongoMigrationProgressDetailsResponse({
  /// Migration duration
  required final pulumi.Input<int> durationInSeconds,

  /// Migration Error
  required final pulumi.Input<String> migrationError,

  /// Migration Status
  required final pulumi.Input<String> migrationStatus,

  /// Processed Document Count
  required final pulumi.Input<double> processedDocumentCount,

  /// Source Document Count
  required final pulumi.Input<double> sourceDocumentCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'durationInSeconds': durationInSeconds,
      'migrationError': migrationError,
      'migrationStatus': migrationStatus,
      'processedDocumentCount': processedDocumentCount,
      'sourceDocumentCount': sourceDocumentCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      durationInSeconds: pulumi.decodeInput(
        map['durationInSeconds'],
        pulumi.decodeInt,
      ),
      migrationError: pulumi.decodeInput(
        map['migrationError'],
        pulumi.decodeString,
      ),
      migrationStatus: pulumi.decodeInput(
        map['migrationStatus'],
        pulumi.decodeString,
      ),
      processedDocumentCount: pulumi.decodeInput(
        map['processedDocumentCount'],
        pulumi.decodeNumber,
      ),
      sourceDocumentCount: pulumi.decodeInput(
        map['sourceDocumentCount'],
        pulumi.decodeNumber,
      ),
    );
  }
}
