// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hierarchy_information.dart';
import 'provisioning_details.dart';

/// Additional Configuration details.
class const AdditionalConfiguration({
  /// Hierarchy of the product which uniquely identifies the configuration.
  required final pulumi.Input<HierarchyInformation> hierarchyInformation,

  /// List Provisioning Details for Devices in Additional Config.
  final pulumi.Input<List<ProvisioningDetails>?>? provisioningDetails,

  /// Quantity of the product.
  required final pulumi.Input<int> quantity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hierarchyInformation':
          pulumi.Input.mapInputValue<
            HierarchyInformation,
            Map<String, dynamic>
          >(hierarchyInformation, (value) => value.toMap()),
      'provisioningDetails':
          ?pulumi.Input.mapOptionalInputValue<
            List<ProvisioningDetails>,
            List<Map<String, dynamic>>
          >(
            provisioningDetails,
            (value) =>
                pulumi.Input.encodeList<
                  ProvisioningDetails,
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
        HierarchyInformation.fromMap,
      ),
      provisioningDetails: pulumi.decodeOptionalInput(
        map['provisioningDetails'],
        (value) => pulumi.decodeObjectList(value, ProvisioningDetails.fromMap),
      ),
      quantity: pulumi.decodeInput(map['quantity'], pulumi.decodeInt),
    );
  }
}
