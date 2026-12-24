// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The storage account blob change feed status of the auto import job.
class const AutoImportJobResponseBlobSyncEvents({
  /// Number of deletions during auto import.
  required final pulumi.Input<double> deletions,

  /// Number of directories imported during auto import.
  required final pulumi.Input<double> importedDirectories,

  /// Number of files imported during auto import.
  required final pulumi.Input<double> importedFiles,

  /// Number of symlinks imported during auto import.
  required final pulumi.Input<double> importedSymlinks,

  /// Date and time of the last Change Feed event consumed.
  required final pulumi.Input<String> lastChangeFeedEventConsumedTime,

  /// Date and time when last fully synchronized.
  required final pulumi.Input<String> lastTimeFullySynchronized,

  /// Number of preexisting directories during auto import.
  required final pulumi.Input<double> preexistingDirectories,

  /// Number of preexisting files during auto import.
  required final pulumi.Input<double> preexistingFiles,

  /// Number of preexisting symlinks during auto import.
  required final pulumi.Input<double> preexistingSymlinks,

  /// Rate of blob import per second during auto import.
  required final pulumi.Input<double> rateOfBlobImport,

  /// Total number of blobs imported during auto import.
  required final pulumi.Input<double> totalBlobsImported,

  /// Total conflicts encountered during auto import.
  required final pulumi.Input<double> totalConflicts,

  /// Total errors encountered during auto import.
  required final pulumi.Input<double> totalErrors,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletions': deletions,
      'importedDirectories': importedDirectories,
      'importedFiles': importedFiles,
      'importedSymlinks': importedSymlinks,
      'lastChangeFeedEventConsumedTime': lastChangeFeedEventConsumedTime,
      'lastTimeFullySynchronized': lastTimeFullySynchronized,
      'preexistingDirectories': preexistingDirectories,
      'preexistingFiles': preexistingFiles,
      'preexistingSymlinks': preexistingSymlinks,
      'rateOfBlobImport': rateOfBlobImport,
      'totalBlobsImported': totalBlobsImported,
      'totalConflicts': totalConflicts,
      'totalErrors': totalErrors,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletions: pulumi.decodeInput(map['deletions'], pulumi.decodeNumber),
      importedDirectories: pulumi.decodeInput(
        map['importedDirectories'],
        pulumi.decodeNumber,
      ),
      importedFiles: pulumi.decodeInput(
        map['importedFiles'],
        pulumi.decodeNumber,
      ),
      importedSymlinks: pulumi.decodeInput(
        map['importedSymlinks'],
        pulumi.decodeNumber,
      ),
      lastChangeFeedEventConsumedTime: pulumi.decodeInput(
        map['lastChangeFeedEventConsumedTime'],
        pulumi.decodeString,
      ),
      lastTimeFullySynchronized: pulumi.decodeInput(
        map['lastTimeFullySynchronized'],
        pulumi.decodeString,
      ),
      preexistingDirectories: pulumi.decodeInput(
        map['preexistingDirectories'],
        pulumi.decodeNumber,
      ),
      preexistingFiles: pulumi.decodeInput(
        map['preexistingFiles'],
        pulumi.decodeNumber,
      ),
      preexistingSymlinks: pulumi.decodeInput(
        map['preexistingSymlinks'],
        pulumi.decodeNumber,
      ),
      rateOfBlobImport: pulumi.decodeInput(
        map['rateOfBlobImport'],
        pulumi.decodeNumber,
      ),
      totalBlobsImported: pulumi.decodeInput(
        map['totalBlobsImported'],
        pulumi.decodeNumber,
      ),
      totalConflicts: pulumi.decodeInput(
        map['totalConflicts'],
        pulumi.decodeNumber,
      ),
      totalErrors: pulumi.decodeInput(map['totalErrors'], pulumi.decodeNumber),
    );
  }
}
