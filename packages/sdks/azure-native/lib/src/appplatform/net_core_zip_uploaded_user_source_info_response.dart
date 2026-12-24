// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Uploaded Jar binary for a deployment
class const NetCoreZipUploadedUserSourceInfoResponse({
  /// The path to the .NET executable relative to zip root
  final pulumi.Input<String?>? netCoreMainEntryPath,

  /// Relative path of the storage which stores the source
  final pulumi.Input<String?>? relativePath,

  /// Runtime version of the .Net file
  final pulumi.Input<String?>? runtimeVersion,

  /// Type of the source uploaded
  /// Expected value is 'NetCoreZip'.
  required final pulumi.Input<String> type,

  /// Version of the source
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'netCoreMainEntryPath': ?netCoreMainEntryPath,
      'relativePath': ?relativePath,
      'runtimeVersion': ?runtimeVersion,
      'type': type,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      netCoreMainEntryPath: pulumi.decodeOptionalInput(
        map['netCoreMainEntryPath'],
        pulumi.decodeString,
      ),
      relativePath: pulumi.decodeOptionalInput(
        map['relativePath'],
        pulumi.decodeString,
      ),
      runtimeVersion: pulumi.decodeOptionalInput(
        map['runtimeVersion'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
