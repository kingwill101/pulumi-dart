// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_identity.dart';
import 'monitoring_instance_properties.dart';

/// {@template pulumi_scom_instance_args_doc}
/// The set of arguments for Instance.
/// {@endtemplate}
/// {@macro pulumi_scom_instance_args_doc}
class const InstanceArgs({
  /// The Azure Active Directory identity of the SCOM instance
  final pulumi.Input<ManagedIdentity?>? identity,

  /// Name of the Azure Monitor Operations Manager Managed Instance (SCOM MI)
  final pulumi.Input<String?>? instanceName,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The properties of a SCOM instance resource
  final pulumi.Input<MonitoringInstanceProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Validation mode for the SCOM managed instance
  final pulumi.Input<bool?>? validationMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'instanceName': ?instanceName,
      'location': ?location,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            MonitoringInstanceProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'validationMode': ?validationMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ManagedIdentity.fromMap,
      ),
      instanceName: pulumi.decodeOptionalInput(
        map['instanceName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        MonitoringInstanceProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      validationMode: pulumi.decodeOptionalInput(
        map['validationMode'],
        pulumi.decodeBool,
      ),
    );
  }
}
