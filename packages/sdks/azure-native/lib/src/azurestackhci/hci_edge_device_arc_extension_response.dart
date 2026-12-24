// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hci_validation_failure_detail_response.dart';

/// Arc extension installed on edge device.
class const HciEdgeDeviceArcExtensionResponse({
  /// Error details while installing Arc extension.
  required final pulumi.Input<List<HciValidationFailureDetailResponse>>
  errorDetails,

  /// Arc extension name installed on edge device.
  required final pulumi.Input<String> extensionName,

  /// Arc Extension Azure resource id.
  required final pulumi.Input<String> extensionResourceId,

  /// Indicates whether the extension is managed by the user or by Azure.
  required final pulumi.Input<String> managedBy,

  /// Arc extension state from arc machine extension.
  required final pulumi.Input<String> state,

  /// Extension version installed.
  required final pulumi.Input<String> typeHandlerVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errorDetails':
          pulumi.Input.mapInputValue<
            List<HciValidationFailureDetailResponse>,
            List<Map<String, dynamic>>
          >(
            errorDetails,
            (value) =>
                pulumi.Input.encodeList<
                  HciValidationFailureDetailResponse,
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
          HciValidationFailureDetailResponse.fromMap,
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
