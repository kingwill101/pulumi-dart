// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sql_connection_info_response.dart';

/// Input for the task that validates connection to SQL Server and also validates source server requirements
class ConnectToSourceSqlServerTaskInputResponse {
  /// Permission group for validations
  final pulumi.Input<String?>? checkPermissionsGroup;

  /// Flag for whether to collect agent jobs from source server.
  final pulumi.Input<bool?>? collectAgentJobs;

  /// Flag for whether to collect databases from source server.
  final pulumi.Input<bool?>? collectDatabases;

  /// Flag for whether to collect logins from source server.
  final pulumi.Input<bool?>? collectLogins;

  /// Flag for whether to collect TDE Certificate names from source server.
  final pulumi.Input<bool?>? collectTdeCertificateInfo;

  /// encrypted key for secure fields
  final pulumi.Input<String?>? encryptedKeyForSecureFields;

  /// Connection information for Source SQL Server
  final pulumi.Input<SqlConnectionInfoResponse> sourceConnectionInfo;

  /// Flag for whether to validate SSIS catalog is reachable on the source server.
  final pulumi.Input<bool?>? validateSsisCatalogOnly;

  /// Creates a new [ConnectToSourceSqlServerTaskInputResponse].
  /// [checkPermissionsGroup] Permission group for validations
  /// [collectAgentJobs] Flag for whether to collect agent jobs from source server.
  /// [collectDatabases] Flag for whether to collect databases from source server.
  /// [collectLogins] Flag for whether to collect logins from source server.
  /// [collectTdeCertificateInfo] Flag for whether to collect TDE Certificate names from source server.
  /// [encryptedKeyForSecureFields] encrypted key for secure fields
  /// [sourceConnectionInfo] Connection information for Source SQL Server
  /// [validateSsisCatalogOnly] Flag for whether to validate SSIS catalog is reachable on the source server.
  new({
    this.checkPermissionsGroup,
    pulumi.Input<bool?>? collectAgentJobs,
    pulumi.Input<bool?>? collectDatabases,
    pulumi.Input<bool?>? collectLogins,
    pulumi.Input<bool?>? collectTdeCertificateInfo,
    this.encryptedKeyForSecureFields,
    required this.sourceConnectionInfo,
    pulumi.Input<bool?>? validateSsisCatalogOnly,
  }) : collectAgentJobs = collectAgentJobs ?? pulumi.Input.fromValue(false),
       collectDatabases = collectDatabases ?? pulumi.Input.fromValue(true),
       collectLogins = collectLogins ?? pulumi.Input.fromValue(false),
       collectTdeCertificateInfo =
           collectTdeCertificateInfo ?? pulumi.Input.fromValue(false),
       validateSsisCatalogOnly =
           validateSsisCatalogOnly ?? pulumi.Input.fromValue(false);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'checkPermissionsGroup': ?checkPermissionsGroup,
      'collectAgentJobs': ?collectAgentJobs,
      'collectDatabases': ?collectDatabases,
      'collectLogins': ?collectLogins,
      'collectTdeCertificateInfo': ?collectTdeCertificateInfo,
      'encryptedKeyForSecureFields': ?encryptedKeyForSecureFields,
      'sourceConnectionInfo':
          pulumi.Input.mapInputValue<
            SqlConnectionInfoResponse,
            Map<String, dynamic>
          >(sourceConnectionInfo, (value) => value.toMap()),
      'validateSsisCatalogOnly': ?validateSsisCatalogOnly,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      checkPermissionsGroup: pulumi.decodeOptionalInput(
        map['checkPermissionsGroup'],
        pulumi.decodeString,
      ),
      collectAgentJobs: pulumi.decodeOptionalInput(
        map['collectAgentJobs'],
        pulumi.decodeBool,
      ),
      collectDatabases: pulumi.decodeOptionalInput(
        map['collectDatabases'],
        pulumi.decodeBool,
      ),
      collectLogins: pulumi.decodeOptionalInput(
        map['collectLogins'],
        pulumi.decodeBool,
      ),
      collectTdeCertificateInfo: pulumi.decodeOptionalInput(
        map['collectTdeCertificateInfo'],
        pulumi.decodeBool,
      ),
      encryptedKeyForSecureFields: pulumi.decodeOptionalInput(
        map['encryptedKeyForSecureFields'],
        pulumi.decodeString,
      ),
      sourceConnectionInfo: pulumi.decodeObjectInput(
        map['sourceConnectionInfo'],
        SqlConnectionInfoResponse.fromMap,
      ),
      validateSsisCatalogOnly: pulumi.decodeOptionalInput(
        map['validateSsisCatalogOnly'],
        pulumi.decodeBool,
      ),
    );
  }
}
