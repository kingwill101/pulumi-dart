// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hierarchy_information_response.dart';
import 'provisioning_details_response.dart';

/// Additional Configuration details.
class const AdditionalConfigurationResponse({
  /// Hierarchy of the product which uniquely identifies the configuration.
  required final pulumi.Input<HierarchyInformationResponse>
  hierarchyInformation,

  /// List Provisioning Details for Devices in Additional Config.
  final pulumi.Input<List<ProvisioningDetailsResponse>?>? provisioningDetails,

  /// Quantity of the product.
  required final pulumi.Input<int> quantity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hierarchyInformation':
          pulumi.Input.mapInputValue<
            HierarchyInformationResponse,
            Map<String, dynamic>
          >(hierarchyInformation, (value) => value.toMap()),
      'provisioningDetails':
          ?pulumi.Input.mapOptionalInputValue<
            List<ProvisioningDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            provisioningDetails,
            (value) =>
                pulumi.Input.encodeList<
                  ProvisioningDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'quantity': quantity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hierarchyInformation: pulumi.decodeObjectInput(
        map['hierarchyInformation'],
        HierarchyInformationResponse.fromMap,
      ),
      provisioningDetails: pulumi.decodeOptionalInput(
        map['provisioningDetails'],
        (value) =>
            pulumi.decodeObjectList(value, ProvisioningDetailsResponse.fromMap),
      ),
      quantity: pulumi.decodeInput(map['quantity'], pulumi.decodeInt),
    );
  }
}
