// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'file_share_response.dart';
import 'selected_certificate_input_response.dart';
import 'sql_connection_info_response.dart';

/// Input for the task that gets TDE certificates in Base64 encoded format.
class const GetTdeCertificatesSqlTaskInputResponse({
  /// Backup file share information for file share to be used for temporarily storing files.
  required final pulumi.Input<FileShareResponse> backupFileShare,

  /// Connection information for SQL Server
  required final pulumi.Input<SqlConnectionInfoResponse> connectionInfo,

  /// List containing certificate names and corresponding password to use for encrypting the exported certificate.
  required final pulumi.Input<List<SelectedCertificateInputResponse>>
  selectedCertificates,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupFileShare':
          pulumi.Input.mapInputValue<FileShareResponse, Map<String, dynamic>>(
            backupFileShare,
            (value) => value.toMap(),
          ),
      'connectionInfo':
          pulumi.Input.mapInputValue<
            SqlConnectionInfoResponse,
            Map<String, dynamic>
          >(connectionInfo, (value) => value.toMap()),
      'selectedCertificates':
          pulumi.Input.mapInputValue<
            List<SelectedCertificateInputResponse>,
            List<Map<String, dynamic>>
          >(
            selectedCertificates,
            (value) =>
                pulumi.Input.encodeList<
                  SelectedCertificateInputResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupFileShare: pulumi.decodeObjectInput(
        map['backupFileShare'],
        FileShareResponse.fromMap,
      ),
      connectionInfo: pulumi.decodeObjectInput(
        map['connectionInfo'],
        SqlConnectionInfoResponse.fromMap,
      ),
      selectedCertificates: pulumi.decodeInput(
        map['selectedCertificates'],
        (value) => pulumi.decodeObjectList(
          value,
          SelectedCertificateInputResponse.fromMap,
        ),
      ),
    );
  }
}
