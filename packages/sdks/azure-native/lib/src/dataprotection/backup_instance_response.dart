// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'datasource_response.dart';
import 'datasource_set_response.dart';
import 'identity_details_response.dart';
import 'policy_info_response.dart';
import 'protection_status_details_response.dart';
import 'secret_store_based_auth_credentials_response.dart';
import 'user_facing_error_response.dart';

/// Backup Instance
class const BackupInstanceResponse({
  /// Specifies the current protection state of the resource
  required final pulumi.Input<String> currentProtectionState,

  /// Gets or sets the data source information.
  required final pulumi.Input<DatasourceResponse> dataSourceInfo,

  /// Gets or sets the data source set information.
  final pulumi.Input<DatasourceSetResponse?>? dataSourceSetInfo,

  /// Credentials to use to authenticate with data source provider.
  final pulumi.Input<SecretStoreBasedAuthCredentialsResponse?>?
  datasourceAuthCredentials,

  /// Gets or sets the Backup Instance friendly name.
  final pulumi.Input<String?>? friendlyName,

  /// Contains information of the Identity Details for the BI.
  /// If it is null, default will be considered as System Assigned.
  final pulumi.Input<IdentityDetailsResponse?>? identityDetails,
  required final pulumi.Input<String> objectType,

  /// Gets or sets the policy information.
  required final pulumi.Input<PolicyInfoResponse> policyInfo,

  /// Specifies the protection error of the resource
  required final pulumi.Input<UserFacingErrorResponse> protectionErrorDetails,

  /// Specifies the protection status of the resource
  required final pulumi.Input<ProtectionStatusDetailsResponse> protectionStatus,

  /// Specifies the provisioning state of the resource i.e. provisioning/updating/Succeeded/Failed
  required final pulumi.Input<String> provisioningState,

  /// ResourceGuardOperationRequests on which LAC check will be performed
  final pulumi.Input<List<String>?>? resourceGuardOperationRequests,

  /// Specifies the type of validation. In case of DeepValidation, all validations from /validateForBackup API will run again.
  final pulumi.Input<String?>? validationType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'currentProtectionState': currentProtectionState,
      'dataSourceInfo':
          pulumi.Input.mapInputValue<DatasourceResponse, Map<String, dynamic>>(
            dataSourceInfo,
            (value) => value.toMap(),
          ),
      'dataSourceSetInfo':
          ?pulumi.Input.mapOptionalInputValue<
            DatasourceSetResponse,
            Map<String, dynamic>
          >(dataSourceSetInfo, (value) => value.toMap()),
      'datasourceAuthCredentials':
          ?pulumi.Input.mapOptionalInputValue<
            SecretStoreBasedAuthCredentialsResponse,
            Map<String, dynamic>
          >(datasourceAuthCredentials, (value) => value.toMap()),
      'friendlyName': ?friendlyName,
      'identityDetails':
          ?pulumi.Input.mapOptionalInputValue<
            IdentityDetailsResponse,
            Map<String, dynamic>
          >(identityDetails, (value) => value.toMap()),
      'objectType': objectType,
      'policyInfo':
          pulumi.Input.mapInputValue<PolicyInfoResponse, Map<String, dynamic>>(
            policyInfo,
            (value) => value.toMap(),
          ),
      'protectionErrorDetails':
          pulumi.Input.mapInputValue<
            UserFacingErrorResponse,
            Map<String, dynamic>
          >(protectionErrorDetails, (value) => value.toMap()),
      'protectionStatus':
          pulumi.Input.mapInputValue<
            ProtectionStatusDetailsResponse,
            Map<String, dynamic>
          >(protectionStatus, (value) => value.toMap()),
      'provisioningState': provisioningState,
      'resourceGuardOperationRequests': ?resourceGuardOperationRequests,
      'validationType': ?validationType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      currentProtectionState: pulumi.decodeInput(
        map['currentProtectionState'],
        pulumi.decodeString,
      ),
      dataSourceInfo: pulumi.decodeObjectInput(
        map['dataSourceInfo'],
        DatasourceResponse.fromMap,
      ),
      dataSourceSetInfo: pulumi.decodeOptionalObjectInput(
        map['dataSourceSetInfo'],
        DatasourceSetResponse.fromMap,
      ),
      datasourceAuthCredentials: pulumi.decodeOptionalObjectInput(
        map['datasourceAuthCredentials'],
        SecretStoreBasedAuthCredentialsResponse.fromMap,
      ),
      friendlyName: pulumi.decodeOptionalInput(
        map['friendlyName'],
        pulumi.decodeString,
      ),
      identityDetails: pulumi.decodeOptionalObjectInput(
        map['identityDetails'],
        IdentityDetailsResponse.fromMap,
      ),
      objectType: pulumi.decodeInput(map['objectType'], pulumi.decodeString),
      policyInfo: pulumi.decodeObjectInput(
        map['policyInfo'],
        PolicyInfoResponse.fromMap,
      ),
      protectionErrorDetails: pulumi.decodeObjectInput(
        map['protectionErrorDetails'],
        UserFacingErrorResponse.fromMap,
      ),
      protectionStatus: pulumi.decodeObjectInput(
        map['protectionStatus'],
        ProtectionStatusDetailsResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      resourceGuardOperationRequests: pulumi.decodeOptionalInput(
        map['resourceGuardOperationRequests'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      validationType: pulumi.decodeOptionalInput(
        map['validationType'],
        pulumi.decodeString,
      ),
    );
  }
}
