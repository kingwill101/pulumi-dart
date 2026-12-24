// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_exadata_infrastructure_customer_contacts_to_send_to_oci.dart';
import 'cloud_exadata_infrastructure_maintenance_window.dart';
import 'cloud_exadata_infrastructure_timeouts.dart';

/// {@template pulumi_odb_cloud_exadata_infrastructure_cloud_exadata_infrastructure_args_doc}
/// The set of arguments for CloudExadataInfrastructure.
/// {@endtemplate}
/// {@macro pulumi_odb_cloud_exadata_infrastructure_cloud_exadata_infrastructure_args_doc}
class const CloudExadataInfrastructureArgs({
  /// Name of the Availability Zone (AZ) where the Exadata infrastructure is located. Changing this will force terraform to create new resource.
  final pulumi.Input<String?>? availabilityZone,

  /// AZ ID of the AZ where the Exadata infrastructure is located. Changing this will force terraform to create new resource.
  required final pulumi.Input<String> availabilityZoneId,

  /// Number of compute instances that the Exadata infrastructure is located. Changing this will force terraform to create new resource.
  final pulumi.Input<int?>? computeCount,

  /// Email addresses of contacts to receive notification from Oracle about maintenance updates for the Exadata infrastructure. Changing this will force terraform to create new resource. See `customerContactsToSendToOci` Block below.
  final pulumi.Input<
    List<CloudExadataInfrastructureCustomerContactsToSendToOci>?
  >?
  customerContactsToSendToOcis,

  /// Database server model type of the Exadata infrastructure. For the list of valid model names, use the ListDbSystemShapes operation. This is a mandatory parameter for Exadata.X11M system shape. Changing this will force terraform to create new resource.
  final pulumi.Input<String?>? databaseServerType,

  /// User-friendly name for the Exadata infrastructure. Changing this will force terraform to create a new resource.
  required final pulumi.Input<String> displayName,

  /// The scheduling details for the maintenance window. Patching and system updates take place during the maintenance window
  required final pulumi.Input<CloudExadataInfrastructureMaintenanceWindow>
  maintenanceWindow,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Model name of the Exadata infrastructure. Changing this will force terraform to create new resource.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> shape,

  /// Number of storage servers that are activated for the Exadata infrastructure. Changing this will force terraform to create new resource.
  final pulumi.Input<int?>? storageCount,

  /// Storage server model type of the Exadata infrastructure. For the list of valid model names, use the ListDbSystemShapes operation. This is a mandatory parameter for Exadata.X11M system shape. Changing this will force terraform to create new resource.
  final pulumi.Input<String?>? storageServerType,

  /// Map of tags to assign to the exadata infrastructure. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<CloudExadataInfrastructureTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityZone': ?availabilityZone,
      'availabilityZoneId': availabilityZoneId,
      'computeCount': ?computeCount,
      'customerContactsToSendToOcis':
          ?pulumi.Input.mapOptionalInputValue<
            List<CloudExadataInfrastructureCustomerContactsToSendToOci>,
            List<Map<String, dynamic>>
          >(
            customerContactsToSendToOcis,
            (value) =>
                pulumi.Input.encodeList<
                  CloudExadataInfrastructureCustomerContactsToSendToOci,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'databaseServerType': ?databaseServerType,
      'displayName': displayName,
      'maintenanceWindow':
          pulumi.Input.mapInputValue<
            CloudExadataInfrastructureMaintenanceWindow,
            Map<String, dynamic>
          >(maintenanceWindow, (value) => value.toMap()),
      'region': ?region,
      'shape': shape,
      'storageCount': ?storageCount,
      'storageServerType': ?storageServerType,
      'tags': ?tags,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            CloudExadataInfrastructureTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityZone: pulumi.decodeOptionalInput(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      availabilityZoneId: pulumi.decodeInput(
        map['availabilityZoneId'],
        pulumi.decodeString,
      ),
      computeCount: pulumi.decodeOptionalInput(
        map['computeCount'],
        pulumi.decodeInt,
      ),
      customerContactsToSendToOcis: pulumi.decodeOptionalInput(
        map['customerContactsToSendToOcis'],
        (value) => pulumi.decodeObjectList(
          value,
          CloudExadataInfrastructureCustomerContactsToSendToOci.fromMap,
        ),
      ),
      databaseServerType: pulumi.decodeOptionalInput(
        map['databaseServerType'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      maintenanceWindow: pulumi.decodeObjectInput(
        map['maintenanceWindow'],
        CloudExadataInfrastructureMaintenanceWindow.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      shape: pulumi.decodeInput(map['shape'], pulumi.decodeString),
      storageCount: pulumi.decodeOptionalInput(
        map['storageCount'],
        pulumi.decodeInt,
      ),
      storageServerType: pulumi.decodeOptionalInput(
        map['storageServerType'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        CloudExadataInfrastructureTimeouts.fromMap,
      ),
    );
  }
}
