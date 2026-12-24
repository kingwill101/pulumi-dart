// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'exadata_infrastructure_maintenance_window.dart';

/// {@template pulumi_oracle_exadata_infrastructure_exadata_infrastructure_args_doc}
/// The set of arguments for ExadataInfrastructure.
/// {@endtemplate}
/// {@macro pulumi_oracle_exadata_infrastructure_exadata_infrastructure_args_doc}
class const ExadataInfrastructureArgs({
  /// The number of compute servers for the Cloud Exadata Infrastructure. Changing this forces a new Cloud Exadata Infrastructure to be created.
  required final pulumi.Input<int> computeCount,

  /// The email address used by Oracle to send notifications regarding databases and infrastructure. Changing this forces a new Cloud Exadata Infrastructure to be created.
  final pulumi.Input<List<String>?>? customerContacts,

  /// The database server model type of the cloud Exadata infrastructure resource. Changing this forces a new Cloud Exadata Infrastructure to be created.
  final pulumi.Input<String?>? databaseServerType,

  /// The user-friendly name for the Cloud Exadata Infrastructure resource. The name does not need to be unique. Changing this forces a new Cloud Exadata Infrastructure to be created.
  required final pulumi.Input<String> displayName,

  /// The Azure Region where the Cloud Exadata Infrastructure should exist. Changing this forces a new Cloud Exadata Infrastructure to be created.
  final pulumi.Input<String?>? location,

  /// One or more `maintenanceWindow` blocks as defined below. Changing this forces a new Cloud Exadata Infrastructure to be created.
  final pulumi.Input<List<ExadataInfrastructureMaintenanceWindow>?>?
  maintenanceWindows,

  /// The name which should be used for this Cloud Exadata Infrastructure. Changing this forces a new Cloud Exadata Infrastructure to be created.
  final pulumi.Input<String?>? name,

  /// The name of the Resource Group where the ODB@A Infrastructure should exist. Changing this forces a new Cloud Exadata Infrastructure to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// The shape of the ODB@A infrastructure resource. Changing this forces a new Cloud Exadata Infrastructure to be created.
  required final pulumi.Input<String> shape,

  /// The number of storage servers for the Cloud Exadata Infrastructure. Changing this forces a new Cloud Exadata Infrastructure to be created.
  required final pulumi.Input<int> storageCount,

  /// The storage server model type of the cloud Exadata infrastructure resource. Changing this forces a new Cloud Exadata Infrastructure to be created.
  final pulumi.Input<String?>? storageServerType,

  /// A mapping of tags which should be assigned to the Cloud Exadata Infrastructure.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Cloud Exadata Infrastructure zones. Changing this forces a new Cloud Exadata Infrastructure to be created.
  required final pulumi.Input<List<String>> zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'computeCount': computeCount,
      'customerContacts': ?customerContacts,
      'databaseServerType': ?databaseServerType,
      'displayName': displayName,
      'location': ?location,
      'maintenanceWindows':
          ?pulumi.Input.mapOptionalInputValue<
            List<ExadataInfrastructureMaintenanceWindow>,
            List<Map<String, dynamic>>
          >(
            maintenanceWindows,
            (value) =>
                pulumi.Input.encodeList<
                  ExadataInfrastructureMaintenanceWindow,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'shape': shape,
      'storageCount': storageCount,
      'storageServerType': ?storageServerType,
      'tags': ?tags,
      'zones': zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      computeCount: pulumi.decodeInput(map['computeCount'], pulumi.decodeInt),
      customerContacts: pulumi.decodeOptionalInput(
        map['customerContacts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      databaseServerType: pulumi.decodeOptionalInput(
        map['databaseServerType'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      maintenanceWindows: pulumi.decodeOptionalInput(
        map['maintenanceWindows'],
        (value) => pulumi.decodeObjectList(
          value,
          ExadataInfrastructureMaintenanceWindow.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      shape: pulumi.decodeInput(map['shape'], pulumi.decodeString),
      storageCount: pulumi.decodeInput(map['storageCount'], pulumi.decodeInt),
      storageServerType: pulumi.decodeOptionalInput(
        map['storageServerType'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      zones: pulumi.decodeInput(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
