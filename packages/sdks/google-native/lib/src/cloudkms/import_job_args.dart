// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'import_job_import_method.dart';
import 'import_job_protection_level.dart';

/// {@template pulumi_cloudkms_v1_import_job_args_doc}
/// The set of arguments for ImportJob.
/// {@endtemplate}
/// {@macro pulumi_cloudkms_v1_import_job_args_doc}
class const ImportJobArgs({
  /// Required. It must be unique within a KeyRing and match the regular expression `[a-zA-Z0-9_-]{1,63}`
  final pulumi.Input<String?>? importJobId,

  /// Immutable. The wrapping method to be used for incoming key material.
  required final pulumi.Input<ImportJobImportMethod> importMethod,
  required final pulumi.Input<String> keyRingId,
  final pulumi.Input<String?>? location,
  final pulumi.Input<String?>? project,

  /// Immutable. The protection level of the ImportJob. This must match the protection_level of the version_template on the CryptoKey you attempt to import into.
  required final pulumi.Input<ImportJobProtectionLevel> protectionLevel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'importJobId': ?importJobId,
      'importMethod': pulumi.Input.mapInputValue<ImportJobImportMethod, String>(
        importMethod,
        (value) => value.wireValue,
      ),
      'keyRingId': keyRingId,
      'location': ?location,
      'project': ?project,
      'protectionLevel':
          pulumi.Input.mapInputValue<ImportJobProtectionLevel, String>(
            protectionLevel,
            (value) => value.wireValue,
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      importJobId: pulumi.decodeOptionalInput(
        map['importJobId'],
        pulumi.decodeString,
      ),
      importMethod: pulumi.decodeEnumInput(
        map['importMethod'],
        ImportJobImportMethod.fromValue,
      ),
      keyRingId: pulumi.decodeInput(map['keyRingId'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      protectionLevel: pulumi.decodeEnumInput(
        map['protectionLevel'],
        ImportJobProtectionLevel.fromValue,
      ),
    );
  }
}
