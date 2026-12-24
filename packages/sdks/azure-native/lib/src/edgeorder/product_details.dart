// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'additional_configuration.dart';
import 'hierarchy_information.dart';
import 'provisioning_details.dart';

/// Represents product details.
class const ProductDetails({
  /// Hierarchy of the product which uniquely identifies the product.
  required final pulumi.Input<HierarchyInformation> hierarchyInformation,

  /// List of additional configurations customer wants in the order item apart from the ones included in the base configuration.
  final pulumi.Input<List<AdditionalConfiguration>?>?
  optInAdditionalConfigurations,

  /// Device Provisioning Details for Parent.
  final pulumi.Input<ProvisioningDetails?>? parentProvisioningDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hierarchyInformation':
          pulumi.Input.mapInputValue<
            HierarchyInformation,
            Map<String, dynamic>
          >(hierarchyInformation, (value) => value.toMap()),
      'optInAdditionalConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<AdditionalConfiguration>,
            List<Map<String, dynamic>>
          >(
            optInAdditionalConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  AdditionalConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'parentProvisioningDetails':
          ?pulumi.Input.mapOptionalInputValue<
            ProvisioningDetails,
            Map<String, dynamic>
          >(parentProvisioningDetails, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hierarchyInformation: pulumi.decodeObjectInput(
        map['hierarchyInformation'],
        HierarchyInformation.fromMap,
      ),
      optInAdditionalConfigurations: pulumi.decodeOptionalInput(
        map['optInAdditionalConfigurations'],
        (value) =>
            pulumi.decodeObjectList(value, AdditionalConfiguration.fromMap),
      ),
      parentProvisioningDetails: pulumi.decodeOptionalObjectInput(
        map['parentProvisioningDetails'],
        ProvisioningDetails.fromMap,
      ),
    );
  }
}
