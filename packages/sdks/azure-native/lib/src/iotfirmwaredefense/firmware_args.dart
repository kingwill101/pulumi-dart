// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'status_message.dart';

/// {@template pulumi_iotfirmwaredefense_firmware_args_doc}
/// The set of arguments for Firmware.
/// {@endtemplate}
/// {@macro pulumi_iotfirmwaredefense_firmware_args_doc}
class FirmwareArgs {
  /// User-specified description of the firmware.
  final pulumi.Input<String?>? description;

  /// File name for a firmware that user uploaded.
  final pulumi.Input<String?>? fileName;

  /// File size of the uploaded firmware image.
  final pulumi.Input<double?>? fileSize;

  /// The id of the firmware.
  final pulumi.Input<String?>? firmwareId;

  /// Firmware model.
  final pulumi.Input<String?>? model;

  /// The name of the resource group. The name is case insensitive.
  final pulumi.Input<String> resourceGroupName;

  /// The status of firmware scan.
  final pulumi.Input<dynamic>? status;

  /// A list of errors or other messages generated during firmware analysis
  final pulumi.Input<List<StatusMessage>?>? statusMessages;

  /// Firmware vendor.
  final pulumi.Input<String?>? vendor;

  /// Firmware version.
  final pulumi.Input<String?>? version;

  /// The name of the firmware analysis workspace.
  final pulumi.Input<String> workspaceName;

  /// Creates a new [FirmwareArgs].
  /// [description] User-specified description of the firmware.
  /// [fileName] File name for a firmware that user uploaded.
  /// [fileSize] File size of the uploaded firmware image.
  /// [firmwareId] The id of the firmware.
  /// [model] Firmware model.
  /// [resourceGroupName] The name of the resource group. The name is case insensitive.
  /// [status] The status of firmware scan.
  /// [statusMessages] A list of errors or other messages generated during firmware analysis
  /// [vendor] Firmware vendor.
  /// [version] Firmware version.
  /// [workspaceName] The name of the firmware analysis workspace.
  new({
    this.description,
    this.fileName,
    this.fileSize,
    this.firmwareId,
    this.model,
    required this.resourceGroupName,
    pulumi.Input<dynamic>? status,
    this.statusMessages,
    this.vendor,
    this.version,
    required this.workspaceName,
  }) : status = status ?? pulumi.Input.fromValue('Pending');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'fileName': ?fileName,
      'fileSize': ?fileSize,
      'firmwareId': ?firmwareId,
      'model': ?model,
      'resourceGroupName': resourceGroupName,
      'status': ?status,
      'statusMessages':
          ?pulumi.Input.mapOptionalInputValue<
            List<StatusMessage>,
            List<Map<String, dynamic>>
          >(
            statusMessages,
            (value) =>
                pulumi.Input.encodeList<StatusMessage, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'vendor': ?vendor,
      'version': ?version,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      fileName: pulumi.decodeOptionalInput(
        map['fileName'],
        pulumi.decodeString,
      ),
      fileSize: pulumi.decodeOptionalInput(
        map['fileSize'],
        pulumi.decodeNumber,
      ),
      firmwareId: pulumi.decodeOptionalInput(
        map['firmwareId'],
        pulumi.decodeString,
      ),
      model: pulumi.decodeOptionalInput(map['model'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], (value) => value),
      statusMessages: pulumi.decodeOptionalInput(
        map['statusMessages'],
        (value) => pulumi.decodeObjectList(value, StatusMessage.fromMap),
      ),
      vendor: pulumi.decodeOptionalInput(map['vendor'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
