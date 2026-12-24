// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'add_recovery_services_provider_input_properties.dart';

/// {@template pulumi_recoveryservices_replication_recovery_services_provider_args_doc}
/// The set of arguments for ReplicationRecoveryServicesProvider.
/// {@endtemplate}
/// {@macro pulumi_recoveryservices_replication_recovery_services_provider_args_doc}
class const ReplicationRecoveryServicesProviderArgs({
  /// Fabric name.
  required final pulumi.Input<String> fabricName,

  /// The properties of an add provider request.
  required final pulumi.Input<AddRecoveryServicesProviderInputProperties>
  properties,

  /// Recovery services provider name.
  final pulumi.Input<String?>? providerName,

  /// The name of the resource group where the recovery services vault is present.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the recovery services vault.
  required final pulumi.Input<String> resourceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fabricName': fabricName,
      'properties':
          pulumi.Input.mapInputValue<
            AddRecoveryServicesProviderInputProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'providerName': ?providerName,
      'resourceGroupName': resourceGroupName,
      'resourceName': resourceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fabricName: pulumi.decodeInput(map['fabricName'], pulumi.decodeString),
      properties: pulumi.decodeObjectInput(
        map['properties'],
        AddRecoveryServicesProviderInputProperties.fromMap,
      ),
      providerName: pulumi.decodeOptionalInput(
        map['providerName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
    );
  }
}
