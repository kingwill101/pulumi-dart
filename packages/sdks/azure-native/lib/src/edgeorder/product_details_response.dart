// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'additional_configuration_response.dart';
import 'configuration_device_details_response.dart';
import 'device_details_response.dart';
import 'display_info_response.dart';
import 'hierarchy_information_response.dart';
import 'provisioning_details_response.dart';
import 'term_commitment_information_response.dart';

/// Represents product details.
class const ProductDetailsResponse({
  /// Details of all child configurations that are part of the order item.
  required final pulumi.Input<List<ConfigurationDeviceDetailsResponse>>
  childConfigurationDeviceDetails,

  /// Display details of the product.
  final pulumi.Input<DisplayInfoResponse?>? displayInfo,

  /// Hierarchy of the product which uniquely identifies the product.
  required final pulumi.Input<HierarchyInformationResponse>
  hierarchyInformation,

  /// Identification type of the configuration.
  required final pulumi.Input<String> identificationType,

  /// List of additional configurations customer wants in the order item apart from the ones included in the base configuration.
  final pulumi.Input<List<AdditionalConfigurationResponse>?>?
  optInAdditionalConfigurations,

  /// Device details of the parent configuration.
  required final pulumi.Input<DeviceDetailsResponse> parentDeviceDetails,

  /// Device Provisioning Details for Parent.
  final pulumi.Input<ProvisioningDetailsResponse?>? parentProvisioningDetails,

  /// Double encryption status of the configuration. Read-only field.
  required final pulumi.Input<String> productDoubleEncryptionStatus,

  /// Term Commitment Information of the Device.
  required final pulumi.Input<TermCommitmentInformationResponse>
  termCommitmentInformation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'childConfigurationDeviceDetails':
          pulumi.Input.mapInputValue<
            List<ConfigurationDeviceDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            childConfigurationDeviceDetails,
            (value) =>
                pulumi.Input.encodeList<
                  ConfigurationDeviceDetailsResponse,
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
      'optInAdditionalConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<AdditionalConfigurationResponse>,
            List<Map<String, dynamic>>
          >(
            optInAdditionalConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  AdditionalConfigurationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'parentDeviceDetails':
          pulumi.Input.mapInputValue<
            DeviceDetailsResponse,
            Map<String, dynamic>
          >(parentDeviceDetails, (value) => value.toMap()),
      'parentProvisioningDetails':
          ?pulumi.Input.mapOptionalInputValue<
            ProvisioningDetailsResponse,
            Map<String, dynamic>
          >(parentProvisioningDetails, (value) => value.toMap()),
      'productDoubleEncryptionStatus': productDoubleEncryptionStatus,
      'termCommitmentInformation':
          pulumi.Input.mapInputValue<
            TermCommitmentInformationResponse,
            Map<String, dynamic>
          >(termCommitmentInformation, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      childConfigurationDeviceDetails: pulumi.decodeInput(
        map['childConfigurationDeviceDetails'],
        (value) => pulumi.decodeObjectList(
          value,
          ConfigurationDeviceDetailsResponse.fromMap,
        ),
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
      optInAdditionalConfigurations: pulumi.decodeOptionalInput(
        map['optInAdditionalConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          AdditionalConfigurationResponse.fromMap,
        ),
      ),
      parentDeviceDetails: pulumi.decodeObjectInput(
        map['parentDeviceDetails'],
        DeviceDetailsResponse.fromMap,
      ),
      parentProvisioningDetails: pulumi.decodeOptionalObjectInput(
        map['parentProvisioningDetails'],
        ProvisioningDetailsResponse.fromMap,
      ),
      productDoubleEncryptionStatus: pulumi.decodeInput(
        map['productDoubleEncryptionStatus'],
        pulumi.decodeString,
      ),
      termCommitmentInformation: pulumi.decodeObjectInput(
        map['termCommitmentInformation'],
        TermCommitmentInformationResponse.fromMap,
      ),
    );
  }
}
