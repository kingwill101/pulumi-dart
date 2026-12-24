// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'availability_information_response.dart';
import 'configuration_response.dart';
import 'cost_information_response.dart';
import 'description_response.dart';
import 'filterable_property_response.dart';
import 'hierarchy_information_response.dart';
import 'image_information_response.dart';

/// Represents a product.
class const ProductResponse({
  /// Availability information of the product system.
  required final pulumi.Input<AvailabilityInformationResponse>
  availabilityInformation,

  /// List of configurations for the product.
  required final pulumi.Input<List<ConfigurationResponse>> configurations,

  /// Cost information for the product system.
  required final pulumi.Input<CostInformationResponse> costInformation,

  /// Description related to the product system.
  required final pulumi.Input<DescriptionResponse> description,

  /// Display Name for the product system.
  required final pulumi.Input<String> displayName,

  /// List of filters supported for a product.
  required final pulumi.Input<List<FilterablePropertyResponse>>
  filterableProperties,

  /// The entity responsible for fulfillment of the item at the given hierarchy level.
  required final pulumi.Input<String> fulfilledBy,

  /// Hierarchy information of a product.
  required final pulumi.Input<HierarchyInformationResponse>
  hierarchyInformation,

  /// Image information for the product system.
  required final pulumi.Input<List<ImageInformationResponse>> imageInformation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityInformation':
          pulumi.Input.mapInputValue<
            AvailabilityInformationResponse,
            Map<String, dynamic>
          >(availabilityInformation, (value) => value.toMap()),
      'configurations':
          pulumi.Input.mapInputValue<
            List<ConfigurationResponse>,
            List<Map<String, dynamic>>
          >(
            configurations,
            (value) =>
                pulumi.Input.encodeList<
                  ConfigurationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'costInformation':
          pulumi.Input.mapInputValue<
            CostInformationResponse,
            Map<String, dynamic>
          >(costInformation, (value) => value.toMap()),
      'description':
          pulumi.Input.mapInputValue<DescriptionResponse, Map<String, dynamic>>(
            description,
            (value) => value.toMap(),
          ),
      'displayName': displayName,
      'filterableProperties':
          pulumi.Input.mapInputValue<
            List<FilterablePropertyResponse>,
            List<Map<String, dynamic>>
          >(
            filterableProperties,
            (value) =>
                pulumi.Input.encodeList<
                  FilterablePropertyResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'fulfilledBy': fulfilledBy,
      'hierarchyInformation':
          pulumi.Input.mapInputValue<
            HierarchyInformationResponse,
            Map<String, dynamic>
          >(hierarchyInformation, (value) => value.toMap()),
      'imageInformation':
          pulumi.Input.mapInputValue<
            List<ImageInformationResponse>,
            List<Map<String, dynamic>>
          >(
            imageInformation,
            (value) =>
                pulumi.Input.encodeList<
                  ImageInformationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityInformation: pulumi.decodeObjectInput(
        map['availabilityInformation'],
        AvailabilityInformationResponse.fromMap,
      ),
      configurations: pulumi.decodeInput(
        map['configurations'],
        (value) =>
            pulumi.decodeObjectList(value, ConfigurationResponse.fromMap),
      ),
      costInformation: pulumi.decodeObjectInput(
        map['costInformation'],
        CostInformationResponse.fromMap,
      ),
      description: pulumi.decodeObjectInput(
        map['description'],
        DescriptionResponse.fromMap,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      filterableProperties: pulumi.decodeInput(
        map['filterableProperties'],
        (value) =>
            pulumi.decodeObjectList(value, FilterablePropertyResponse.fromMap),
      ),
      fulfilledBy: pulumi.decodeInput(map['fulfilledBy'], pulumi.decodeString),
      hierarchyInformation: pulumi.decodeObjectInput(
        map['hierarchyInformation'],
        HierarchyInformationResponse.fromMap,
      ),
      imageInformation: pulumi.decodeInput(
        map['imageInformation'],
        (value) =>
            pulumi.decodeObjectList(value, ImageInformationResponse.fromMap),
      ),
    );
  }
}
