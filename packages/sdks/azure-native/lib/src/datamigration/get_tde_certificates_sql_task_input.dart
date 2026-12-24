// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'file_share.dart';
import 'selected_certificate_input.dart';
import 'sql_connection_info.dart';

/// Input for the task that gets TDE certificates in Base64 encoded format.
class const GetTdeCertificatesSqlTaskInput({
  /// Backup file share information for file share to be used for temporarily storing files.
  required final pulumi.Input<FileShare> backupFileShare,

  /// Connection information for SQL Server
  required final pulumi.Input<SqlConnectionInfo> connectionInfo,

  /// List containing certificate names and corresponding password to use for encrypting the exported certificate.
  required final pulumi.Input<List<SelectedCertificateInput>>
  selectedCertificates,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupFileShare':
          pulumi.Input.mapInputValue<FileShare, Map<String, dynamic>>(
            backupFileShare,
            (value) => value.toMap(),
          ),
      'connectionInfo':
          pulumi.Input.mapInputValue<SqlConnectionInfo, Map<String, dynamic>>(
            connectionInfo,
            (value) => value.toMap(),
          ),
      'selectedCertificates':
          pulumi.Input.mapInputValue<
            List<SelectedCertificateInput>,
            List<Map<String, dynamic>>
          >(
            selectedCertificates,
            (value) =>
                pulumi.Input.encodeList<
                  SelectedCertificateInput,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupFileShare: pulumi.decodeObjectInput(
        map['backupFileShare'],
        FileShare.fromMap,
      ),
      connectionInfo: pulumi.decodeObjectInput(
        map['connectionInfo'],
        SqlConnectionInfo.fromMap,
      ),
      selectedCertificates: pulumi.decodeInput(
        map['selectedCertificates'],
        (value) =>
            pulumi.decodeObjectList(value, SelectedCertificateInput.fromMap),
      ),
    );
  }
}
