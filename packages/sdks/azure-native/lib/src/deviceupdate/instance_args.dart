// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'diagnostic_storage_properties.dart';
import 'iot_hub_settings.dart';

/// {@template pulumi_deviceupdate_instance_args_doc}
/// The set of arguments for Instance.
/// {@endtemplate}
/// {@macro pulumi_deviceupdate_instance_args_doc}
class const InstanceArgs({
  /// Account name.
  required final pulumi.Input<String> accountName,

  /// Customer-initiated diagnostic log collection storage properties
  final pulumi.Input<DiagnosticStorageProperties?>? diagnosticStorageProperties,

  /// Enables or Disables the diagnostic logs collection
  final pulumi.Input<bool?>? enableDiagnostics,

  /// Instance name.
  final pulumi.Input<String?>? instanceName,

  /// List of IoT Hubs associated with the account.
  final pulumi.Input<List<IotHubSettings>?>? iotHubs,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'diagnosticStorageProperties':
          ?pulumi.Input.mapOptionalInputValue<
            DiagnosticStorageProperties,
            Map<String, dynamic>
          >(diagnosticStorageProperties, (value) => value.toMap()),
      'enableDiagnostics': ?enableDiagnostics,
      'instanceName': ?instanceName,
      'iotHubs':
          ?pulumi.Input.mapOptionalInputValue<
            List<IotHubSettings>,
            List<Map<String, dynamic>>
          >(
            iotHubs,
            (value) =>
                pulumi.Input.encodeList<IotHubSettings, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      diagnosticStorageProperties: pulumi.decodeOptionalObjectInput(
        map['diagnosticStorageProperties'],
        DiagnosticStorageProperties.fromMap,
      ),
      enableDiagnostics: pulumi.decodeOptionalInput(
        map['enableDiagnostics'],
        pulumi.decodeBool,
      ),
      instanceName: pulumi.decodeOptionalInput(
        map['instanceName'],
        pulumi.decodeString,
      ),
      iotHubs: pulumi.decodeOptionalInput(
        map['iotHubs'],
        (value) => pulumi.decodeObjectList(value, IotHubSettings.fromMap),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
