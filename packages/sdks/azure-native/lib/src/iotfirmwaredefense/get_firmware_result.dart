// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'status_message_response.dart';
import 'system_data_response.dart';

/// Result data returned by getFirmware.
class GetFirmwareResult {
  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// User-specified description of the firmware.
  final String? description;

  /// File name for a firmware that user uploaded.
  final String? fileName;

  /// File size of the uploaded firmware image.
  final double? fileSize;

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id;

  /// Firmware model.
  final String? model;

  /// The name of the resource
  final String? name;

  /// Provisioning state of the resource.
  final String? provisioningState;

  /// The status of firmware scan.
  final String? status;

  /// A list of errors or other messages generated during firmware analysis
  final List<StatusMessageResponse>? statusMessages;

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData;

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type;

  /// Firmware vendor.
  final String? vendor;

  /// Firmware version.
  final String? version;

  /// Creates a new [GetFirmwareResult].
  /// [azureApiVersion] The Azure API version of the resource.
  /// [description] User-specified description of the firmware.
  /// [fileName] File name for a firmware that user uploaded.
  /// [fileSize] File size of the uploaded firmware image.
  /// [id] Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  /// [model] Firmware model.
  /// [name] The name of the resource
  /// [provisioningState] Provisioning state of the resource.
  /// [status] The status of firmware scan.
  /// [statusMessages] A list of errors or other messages generated during firmware analysis
  /// [systemData] Azure Resource Manager metadata containing createdBy and modifiedBy information.
  /// [type] The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  /// [vendor] Firmware vendor.
  /// [version] Firmware version.
  new({
    this.azureApiVersion,
    this.description,
    this.fileName,
    this.fileSize,
    this.id,
    this.model,
    this.name,
    this.provisioningState,
    String? status,
    this.statusMessages,
    this.systemData,
    this.type,
    this.vendor,
    this.version,
  }) : status = status ?? 'Pending';

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'description': ?description,
      'fileName': ?fileName,
      'fileSize': ?fileSize,
      'id': ?id,
      'model': ?model,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'status': ?status,
      'statusMessages': ?switch (statusMessages) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<StatusMessageResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'systemData': ?systemData?.toMap(),
      'type': ?type,
      'vendor': ?vendor,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      fileName: pulumi.decodeOptional(map['fileName'], pulumi.decodeString),
      fileSize: pulumi.decodeOptional(map['fileSize'], pulumi.decodeNumber),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      model: pulumi.decodeOptional(map['model'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      statusMessages: pulumi.decodeOptional(
        map['statusMessages'],
        (value) =>
            pulumi.decodeObjectList(value, StatusMessageResponse.fromMap),
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      vendor: pulumi.decodeOptional(map['vendor'], pulumi.decodeString),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
    );
  }
}
