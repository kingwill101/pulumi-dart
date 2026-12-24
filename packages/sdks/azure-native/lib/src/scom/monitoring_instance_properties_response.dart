// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_hybrid_benefit_properties_response.dart';
import 'database_instance_properties_response.dart';
import 'domain_controller_properties_response.dart';
import 'domain_user_credentials_response.dart';
import 'gmsa_details_response.dart';
import 'log_analytics_configuration_response.dart';
import 'managed_instance_operation_status_response.dart';
import 'management_server_properties_response.dart';

/// The properties of a SCOM instance resource
class const MonitoringInstancePropertiesResponse({
  /// The properties to enable Azure Hybrid benefit for various SCOM infrastructure license.
  final pulumi.Input<AzureHybridBenefitPropertiesResponse?>? azureHybridBenefit,

  /// The database instance where the SCOM Operational and Warehouse databases will be stored.
  final pulumi.Input<DatabaseInstancePropertiesResponse?>? databaseInstance,

  /// Domain controller details
  final pulumi.Input<DomainControllerPropertiesResponse?>? domainController,

  /// Domain user which will be used to join VMs to domain and login to VMs.
  final pulumi.Input<DomainUserCredentialsResponse?>? domainUserCredentials,

  /// Gmsa Details for load balancer and vmss
  final pulumi.Input<GmsaDetailsResponse?>? gmsaDetails,

  /// Details of Log Analytics workspace and data being ingested.
  required final pulumi.Input<LogAnalyticsConfigurationResponse>
  logAnalyticsProperties,

  /// List of management server endpoints
  required final pulumi.Input<List<ManagementServerPropertiesResponse>>
  managementEndpoints,

  /// Gets status of current and latest SCOM managed instance operations.
  required final pulumi.Input<List<ManagedInstanceOperationStatusResponse>>
  operationsStatus,

  /// SCOM product version to be installed on instance
  required final pulumi.Input<String> productVersion,

  /// Gets or sets the provisioning state.
  required final pulumi.Input<String> provisioningState,

  /// Virtual Network subnet id on which Aquila instance will be provisioned
  final pulumi.Input<String?>? vNetSubnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureHybridBenefit':
          ?pulumi.Input.mapOptionalInputValue<
            AzureHybridBenefitPropertiesResponse,
            Map<String, dynamic>
          >(azureHybridBenefit, (value) => value.toMap()),
      'databaseInstance':
          ?pulumi.Input.mapOptionalInputValue<
            DatabaseInstancePropertiesResponse,
            Map<String, dynamic>
          >(databaseInstance, (value) => value.toMap()),
      'domainController':
          ?pulumi.Input.mapOptionalInputValue<
            DomainControllerPropertiesResponse,
            Map<String, dynamic>
          >(domainController, (value) => value.toMap()),
      'domainUserCredentials':
          ?pulumi.Input.mapOptionalInputValue<
            DomainUserCredentialsResponse,
            Map<String, dynamic>
          >(domainUserCredentials, (value) => value.toMap()),
      'gmsaDetails':
          ?pulumi.Input.mapOptionalInputValue<
            GmsaDetailsResponse,
            Map<String, dynamic>
          >(gmsaDetails, (value) => value.toMap()),
      'logAnalyticsProperties':
          pulumi.Input.mapInputValue<
            LogAnalyticsConfigurationResponse,
            Map<String, dynamic>
          >(logAnalyticsProperties, (value) => value.toMap()),
      'managementEndpoints':
          pulumi.Input.mapInputValue<
            List<ManagementServerPropertiesResponse>,
            List<Map<String, dynamic>>
          >(
            managementEndpoints,
            (value) =>
                pulumi.Input.encodeList<
                  ManagementServerPropertiesResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'operationsStatus':
          pulumi.Input.mapInputValue<
            List<ManagedInstanceOperationStatusResponse>,
            List<Map<String, dynamic>>
          >(
            operationsStatus,
            (value) =>
                pulumi.Input.encodeList<
                  ManagedInstanceOperationStatusResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'productVersion': productVersion,
      'provisioningState': provisioningState,
      'vNetSubnetId': ?vNetSubnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureHybridBenefit: pulumi.decodeOptionalObjectInput(
        map['azureHybridBenefit'],
        AzureHybridBenefitPropertiesResponse.fromMap,
      ),
      databaseInstance: pulumi.decodeOptionalObjectInput(
        map['databaseInstance'],
        DatabaseInstancePropertiesResponse.fromMap,
      ),
      domainController: pulumi.decodeOptionalObjectInput(
        map['domainController'],
        DomainControllerPropertiesResponse.fromMap,
      ),
      domainUserCredentials: pulumi.decodeOptionalObjectInput(
        map['domainUserCredentials'],
        DomainUserCredentialsResponse.fromMap,
      ),
      gmsaDetails: pulumi.decodeOptionalObjectInput(
        map['gmsaDetails'],
        GmsaDetailsResponse.fromMap,
      ),
      logAnalyticsProperties: pulumi.decodeObjectInput(
        map['logAnalyticsProperties'],
        LogAnalyticsConfigurationResponse.fromMap,
      ),
      managementEndpoints: pulumi.decodeInput(
        map['managementEndpoints'],
        (value) => pulumi.decodeObjectList(
          value,
          ManagementServerPropertiesResponse.fromMap,
        ),
      ),
      operationsStatus: pulumi.decodeInput(
        map['operationsStatus'],
        (value) => pulumi.decodeObjectList(
          value,
          ManagedInstanceOperationStatusResponse.fromMap,
        ),
      ),
      productVersion: pulumi.decodeInput(
        map['productVersion'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      vNetSubnetId: pulumi.decodeOptionalInput(
        map['vNetSubnetId'],
        pulumi.decodeString,
      ),
    );
  }
}
