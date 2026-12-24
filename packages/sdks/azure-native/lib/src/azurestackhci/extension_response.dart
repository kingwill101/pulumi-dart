// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'error_detail_hci_edge_device_response.dart';

/// Arc extension installed on edge device.
class ExtensionResponse {
  /// Error details while installing Arc extension.
  final pulumi.Input<List<ErrorDetailHciEdgeDeviceResponse>> errorDetails;

  /// Arc extension name installed on edge device.
  final pulumi.Input<String> extensionName;

  /// Arc Extension Azure resource id.
  final pulumi.Input<String> extensionResourceId;

  /// Extension managed by user or Azure.
  final pulumi.Input<String> managedBy;

  /// Arc extension state from arc machine extension.
  final pulumi.Input<String> state;

  /// Extension version installed.
  final pulumi.Input<String> typeHandlerVersion;

  /// Creates a new [ExtensionResponse].
  /// [errorDetails] Error details while installing Arc extension.
  /// [extensionName] Arc extension name installed on edge device.
  /// [extensionResourceId] Arc Extension Azure resource id.
  /// [managedBy] Extension managed by user or Azure.
  /// [state] Arc extension state from arc machine extension.
  /// [typeHandlerVersion] Extension version installed.
  new({
    required this.errorDetails,
    required this.extensionName,
    required this.extensionResourceId,
    pulumi.Input<String>? managedBy,
    required this.state,
    required this.typeHandlerVersion,
  }) : managedBy = managedBy ?? pulumi.Input.fromValue('Azure');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errorDetails':
          pulumi.Input.mapInputValue<
            List<ErrorDetailHciEdgeDeviceResponse>,
            List<Map<String, dynamic>>
          >(
            errorDetails,
            (value) =>
                pulumi.Input.encodeList<
                  ErrorDetailHciEdgeDeviceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'extensionName': extensionName,
      'extensionResourceId': extensionResourceId,
      'managedBy': managedBy,
      'state': state,
      'typeHandlerVersion': typeHandlerVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errorDetails: pulumi.decodeInput(
        map['errorDetails'],
        (value) => pulumi.decodeObjectList(
          value,
          ErrorDetailHciEdgeDeviceResponse.fromMap,
        ),
      ),
      extensionName: pulumi.decodeInput(
        map['extensionName'],
        pulumi.decodeString,
      ),
      extensionResourceId: pulumi.decodeInput(
        map['extensionResourceId'],
        pulumi.decodeString,
      ),
      managedBy: pulumi.decodeInput(map['managedBy'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      typeHandlerVersion: pulumi.decodeInput(
        map['typeHandlerVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
