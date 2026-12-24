// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'files_synchronization_configuration_expiration_data_rule.dart';
import 'files_synchronization_configuration_import_data_rule.dart';

/// {@template pulumi_s3_files_synchronization_configuration_files_synchronization_configuration_args_doc}
/// The set of arguments for FilesSynchronizationConfiguration.
/// {@endtemplate}
/// {@macro pulumi_s3_files_synchronization_configuration_files_synchronization_configuration_args_doc}
class const FilesSynchronizationConfigurationArgs({
  /// Expiration data rule configuration. See `expirationDataRule` below.
  final pulumi.Input<
    List<FilesSynchronizationConfigurationExpirationDataRule>?
  >?
  expirationDataRules,

  /// File system ID. Changing this value forces replacement.
  required final pulumi.Input<String> fileSystemId,

  /// One or more import data rules. See `importDataRule` below.
  ///
  /// The following arguments are optional:
  final pulumi.Input<List<FilesSynchronizationConfigurationImportDataRule>?>?
  importDataRules,

  /// Version number of the synchronization configuration. If omitted, the service assigns it and the value is exported after apply.
  final pulumi.Input<int?>? latestVersionNumber,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expirationDataRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<FilesSynchronizationConfigurationExpirationDataRule>,
            List<Map<String, dynamic>>
          >(
            expirationDataRules,
            (value) =>
                pulumi.Input.encodeList<
                  FilesSynchronizationConfigurationExpirationDataRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'fileSystemId': fileSystemId,
      'importDataRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<FilesSynchronizationConfigurationImportDataRule>,
            List<Map<String, dynamic>>
          >(
            importDataRules,
            (value) =>
                pulumi.Input.encodeList<
                  FilesSynchronizationConfigurationImportDataRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'latestVersionNumber': ?latestVersionNumber,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expirationDataRules: pulumi.decodeOptionalInput(
        map['expirationDataRules'],
        (value) => pulumi.decodeObjectList(
          value,
          FilesSynchronizationConfigurationExpirationDataRule.fromMap,
        ),
      ),
      fileSystemId: pulumi.decodeInput(
        map['fileSystemId'],
        pulumi.decodeString,
      ),
      importDataRules: pulumi.decodeOptionalInput(
        map['importDataRules'],
        (value) => pulumi.decodeObjectList(
          value,
          FilesSynchronizationConfigurationImportDataRule.fromMap,
        ),
      ),
      latestVersionNumber: pulumi.decodeOptionalInput(
        map['latestVersionNumber'],
        pulumi.decodeInt,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
