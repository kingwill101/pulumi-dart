// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'device_details_response.dart';
import 'display_info_response.dart';
import 'hierarchy_information_response.dart';
import 'term_commitment_information_response.dart';

/// Device details for configuration.
class const ConfigurationDeviceDetailsResponse({
  /// List of device details.
  required final pulumi.Input<List<DeviceDetailsResponse>> deviceDetails,

  /// Display details of the product.
  final pulumi.Input<DisplayInfoResponse?>? displayInfo,

  /// Hierarchy of the product which uniquely identifies the configuration.
  required final pulumi.Input<HierarchyInformationResponse>
  hierarchyInformation,

  /// Identification type of the configuration.
  required final pulumi.Input<String> identificationType,

  /// Quantity of the product.
  required final pulumi.Input<int> quantity,

  /// Term Commitment Information of the Device.
  required final pulumi.Input<TermCommitmentInformationResponse>
  termCommitmentInformation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deviceDetails':
          pulumi.Input.mapInputValue<
            List<DeviceDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            deviceDetails,
            (value) =>
                pulumi.Input.encodeList<
                  DeviceDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'displayInfo':
          ?pulumi.Input.mapOptionalInputValue<
            DisplayInfoResponse,
            Map<String, dynamic>
          >(displayInfo, (value) => value.toMap()),
      'hierarchyInformation':
          pulumi.Input.mapInputValue<
            HierarchyInformationResponse,
            Map<String, dynamic>
          >(hierarchyInformation, (value) => value.toMap()),
      'identificationType': identificationType,
      'quantity': quantity,
      'termCommitmentInformation':
          pulumi.Input.mapInputValue<
            TermCommitmentInformationResponse,
            Map<String, dynamic>
          >(termCommitmentInformation, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deviceDetails: pulumi.decodeInput(
        map['deviceDetails'],
        (value) =>
            pulumi.decodeObjectList(value, DeviceDetailsResponse.fromMap),
      ),
      displayInfo: pulumi.decodeOptionalObjectInput(
        map['displayInfo'],
        DisplayInfoResponse.fromMap,
      ),
      hierarchyInformation: pulumi.decodeObjectInput(
        map['hierarchyInformation'],
        HierarchyInformationResponse.fromMap,
      ),
      identificationType: pulumi.decodeInput(
        map['identificationType'],
        pulumi.decodeString,
      ),
      quantity: pulumi.decodeInput(map['quantity'], pulumi.decodeInt),
      termCommitmentInformation: pulumi.decodeObjectInput(
        map['termCommitmentInformation'],
        TermCommitmentInformationResponse.fromMap,
      ),
    );
  }
}
