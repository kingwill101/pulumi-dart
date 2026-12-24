// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_hybrid_benefit_properties.dart';
import 'database_instance_properties.dart';
import 'domain_controller_properties.dart';
import 'domain_user_credentials.dart';
import 'gmsa_details.dart';

/// The properties of a SCOM instance resource
class const MonitoringInstanceProperties({
  /// The properties to enable Azure Hybrid benefit for various SCOM infrastructure license.
  final pulumi.Input<AzureHybridBenefitProperties?>? azureHybridBenefit,

  /// The database instance where the SCOM Operational and Warehouse databases will be stored.
  final pulumi.Input<DatabaseInstanceProperties?>? databaseInstance,

  /// Domain controller details
  final pulumi.Input<DomainControllerProperties?>? domainController,

  /// Domain user which will be used to join VMs to domain and login to VMs.
  final pulumi.Input<DomainUserCredentials?>? domainUserCredentials,

  /// Gmsa Details for load balancer and vmss
  final pulumi.Input<GmsaDetails?>? gmsaDetails,

  /// Virtual Network subnet id on which Aquila instance will be provisioned
  final pulumi.Input<String?>? vNetSubnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureHybridBenefit':
          ?pulumi.Input.mapOptionalInputValue<
            AzureHybridBenefitProperties,
            Map<String, dynamic>
          >(azureHybridBenefit, (value) => value.toMap()),
      'databaseInstance':
          ?pulumi.Input.mapOptionalInputValue<
            DatabaseInstanceProperties,
            Map<String, dynamic>
          >(databaseInstance, (value) => value.toMap()),
      'domainController':
          ?pulumi.Input.mapOptionalInputValue<
            DomainControllerProperties,
            Map<String, dynamic>
          >(domainController, (value) => value.toMap()),
      'domainUserCredentials':
          ?pulumi.Input.mapOptionalInputValue<
            DomainUserCredentials,
            Map<String, dynamic>
          >(domainUserCredentials, (value) => value.toMap()),
      'gmsaDetails':
          ?pulumi.Input.mapOptionalInputValue<
            GmsaDetails,
            Map<String, dynamic>
          >(gmsaDetails, (value) => value.toMap()),
      'vNetSubnetId': ?vNetSubnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureHybridBenefit: pulumi.decodeOptionalObjectInput(
        map['azureHybridBenefit'],
        AzureHybridBenefitProperties.fromMap,
      ),
      databaseInstance: pulumi.decodeOptionalObjectInput(
        map['databaseInstance'],
        DatabaseInstanceProperties.fromMap,
      ),
      domainController: pulumi.decodeOptionalObjectInput(
        map['domainController'],
        DomainControllerProperties.fromMap,
      ),
      domainUserCredentials: pulumi.decodeOptionalObjectInput(
        map['domainUserCredentials'],
        DomainUserCredentials.fromMap,
      ),
      gmsaDetails: pulumi.decodeOptionalObjectInput(
        map['gmsaDetails'],
        GmsaDetails.fromMap,
      ),
      vNetSubnetId: pulumi.decodeOptionalInput(
        map['vNetSubnetId'],
        pulumi.decodeString,
      ),
    );
  }
}
