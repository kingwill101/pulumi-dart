// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'datasource.dart';
import 'datasource_set.dart';
import 'identity_details.dart';
import 'policy_info.dart';
import 'secret_store_based_auth_credentials.dart';

/// Backup Instance
class const BackupInstance({
  /// Gets or sets the data source information.
  required final pulumi.Input<Datasource> dataSourceInfo,

  /// Gets or sets the data source set information.
  final pulumi.Input<DatasourceSet?>? dataSourceSetInfo,

  /// Credentials to use to authenticate with data source provider.
  final pulumi.Input<SecretStoreBasedAuthCredentials?>?
  datasourceAuthCredentials,

  /// Gets or sets the Backup Instance friendly name.
  final pulumi.Input<String?>? friendlyName,

  /// Contains information of the Identity Details for the BI.
  /// If it is null, default will be considered as System Assigned.
  final pulumi.Input<IdentityDetails?>? identityDetails,
  required final pulumi.Input<String> objectType,

  /// Gets or sets the policy information.
  required final pulumi.Input<PolicyInfo> policyInfo,

  /// ResourceGuardOperationRequests on which LAC check will be performed
  final pulumi.Input<List<String>?>? resourceGuardOperationRequests,

  /// Specifies the type of validation. In case of DeepValidation, all validations from /validateForBackup API will run again.
  final pulumi.Input<dynamic>? validationType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataSourceInfo':
          pulumi.Input.mapInputValue<Datasource, Map<String, dynamic>>(
            dataSourceInfo,
            (value) => value.toMap(),
          ),
      'dataSourceSetInfo':
          ?pulumi.Input.mapOptionalInputValue<
            DatasourceSet,
            Map<String, dynamic>
          >(dataSourceSetInfo, (value) => value.toMap()),
      'datasourceAuthCredentials':
          ?pulumi.Input.mapOptionalInputValue<
            SecretStoreBasedAuthCredentials,
            Map<String, dynamic>
          >(datasourceAuthCredentials, (value) => value.toMap()),
      'friendlyName': ?friendlyName,
      'identityDetails':
          ?pulumi.Input.mapOptionalInputValue<
            IdentityDetails,
            Map<String, dynamic>
          >(identityDetails, (value) => value.toMap()),
      'objectType': objectType,
      'policyInfo':
          pulumi.Input.mapInputValue<PolicyInfo, Map<String, dynamic>>(
            policyInfo,
            (value) => value.toMap(),
          ),
      'resourceGuardOperationRequests': ?resourceGuardOperationRequests,
      'validationType': ?validationType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataSourceInfo: pulumi.decodeObjectInput(
        map['dataSourceInfo'],
        Datasource.fromMap,
      ),
      dataSourceSetInfo: pulumi.decodeOptionalObjectInput(
        map['dataSourceSetInfo'],
        DatasourceSet.fromMap,
      ),
      datasourceAuthCredentials: pulumi.decodeOptionalObjectInput(
        map['datasourceAuthCredentials'],
        SecretStoreBasedAuthCredentials.fromMap,
      ),
      friendlyName: pulumi.decodeOptionalInput(
        map['friendlyName'],
        pulumi.decodeString,
      ),
      identityDetails: pulumi.decodeOptionalObjectInput(
        map['identityDetails'],
        IdentityDetails.fromMap,
      ),
      objectType: pulumi.decodeInput(map['objectType'], pulumi.decodeString),
      policyInfo: pulumi.decodeObjectInput(
        map['policyInfo'],
        PolicyInfo.fromMap,
      ),
      resourceGuardOperationRequests: pulumi.decodeOptionalInput(
        map['resourceGuardOperationRequests'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      validationType: pulumi.decodeOptionalInput(
        map['validationType'],
        (value) => value,
      ),
    );
  }
}
