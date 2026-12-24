// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'availability_information_response.dart';
import 'cost_information_response.dart';
import 'description_response.dart';
import 'dimensions_response.dart';
import 'filterable_property_response.dart';
import 'grouped_child_configurations_response.dart';
import 'hierarchy_information_response.dart';
import 'image_information_response.dart';
import 'specification_response.dart';

/// Child configuration object.
class const ChildConfigurationResponse({
  /// Availability information of the product system.
  required final pulumi.Input<AvailabilityInformationResponse>
  availabilityInformation,

  /// Child configuration type.
  required final pulumi.Input<String> childConfigurationType,

  /// Different types of child configurations which exist for this configuration, these can be used to populate the child configuration filter.
  required final pulumi.Input<List<String>> childConfigurationTypes,

  /// Cost information for the product system.
  required final pulumi.Input<CostInformationResponse> costInformation,

  /// Description related to the product system.
  required final pulumi.Input<DescriptionResponse> description,

  /// Dimensions of the configuration.
  required final pulumi.Input<DimensionsResponse> dimensions,

  /// Display Name for the product system.
  required final pulumi.Input<String> displayName,

  /// List of filters supported for a product.
  required final pulumi.Input<List<FilterablePropertyResponse>>
  filterableProperties,

  /// The entity responsible for fulfillment of the item at the given hierarchy level.
  required final pulumi.Input<String> fulfilledBy,

  /// Child configurations present for the configuration after applying child configuration filter, grouped by the category name of the child configuration.
  required final pulumi.Input<List<GroupedChildConfigurationsResponse>>
  groupedChildConfigurations,

  /// Hierarchy information of a product.
  required final pulumi.Input<HierarchyInformationResponse>
  hierarchyInformation,

  /// Image information for the product system.
  required final pulumi.Input<List<ImageInformationResponse>> imageInformation,

  /// Flag to indicate if the child configuration is part of the base configuration, which means the customer need not pass this configuration in OptInAdditionalConfigurations while placing an order, it will be shipped by default.
  required final pulumi.Input<bool> isPartOfBaseConfiguration,

  /// Maximum quantity a customer can order while choosing this configuration.
  required final pulumi.Input<int> maximumQuantity,

  /// Minimum quantity a customer can order while choosing this configuration.
  required final pulumi.Input<int> minimumQuantity,

  /// Determining nature of provisioning that the configuration supports.
  required final pulumi.Input<String> provisioningSupport,

  /// Specifications of the configuration.
  required final pulumi.Input<List<SpecificationResponse>> specifications,

  /// The Term Commitment Durations that are supported for a configuration.
  required final pulumi.Input<List<String>> supportedTermCommitmentDurations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityInformation':
          pulumi.Input.mapInputValue<
            AvailabilityInformationResponse,
            Map<String, dynamic>
          >(availabilityInformation, (value) => value.toMap()),
      'childConfigurationType': childConfigurationType,
      'childConfigurationTypes': childConfigurationTypes,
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
      'dimensions':
          pulumi.Input.mapInputValue<DimensionsResponse, Map<String, dynamic>>(
            dimensions,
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
      'groupedChildConfigurations':
          pulumi.Input.mapInputValue<
            List<GroupedChildConfigurationsResponse>,
            List<Map<String, dynamic>>
          >(
            groupedChildConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  GroupedChildConfigurationsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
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
      'isPartOfBaseConfiguration': isPartOfBaseConfiguration,
      'maximumQuantity': maximumQuantity,
      'minimumQuantity': minimumQuantity,
      'provisioningSupport': provisioningSupport,
      'specifications':
          pulumi.Input.mapInputValue<
            List<SpecificationResponse>,
            List<Map<String, dynamic>>
          >(
            specifications,
            (value) =>
                pulumi.Input.encodeList<
                  SpecificationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'supportedTermCommitmentDurations': supportedTermCommitmentDurations,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityInformation: pulumi.decodeObjectInput(
        map['availabilityInformation'],
        AvailabilityInformationResponse.fromMap,
      ),
      childConfigurationType: pulumi.decodeInput(
        map['childConfigurationType'],
        pulumi.decodeString,
      ),
      childConfigurationTypes: pulumi.decodeInput(
        map['childConfigurationTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      costInformation: pulumi.decodeObjectInput(
        map['costInformation'],
        CostInformationResponse.fromMap,
      ),
      description: pulumi.decodeObjectInput(
        map['description'],
        DescriptionResponse.fromMap,
      ),
      dimensions: pulumi.decodeObjectInput(
        map['dimensions'],
        DimensionsResponse.fromMap,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      filterableProperties: pulumi.decodeInput(
        map['filterableProperties'],
        (value) =>
            pulumi.decodeObjectList(value, FilterablePropertyResponse.fromMap),
      ),
      fulfilledBy: pulumi.decodeInput(map['fulfilledBy'], pulumi.decodeString),
      groupedChildConfigurations: pulumi.decodeInput(
        map['groupedChildConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GroupedChildConfigurationsResponse.fromMap,
        ),
      ),
      hierarchyInformation: pulumi.decodeObjectInput(
        map['hierarchyInformation'],
        HierarchyInformationResponse.fromMap,
      ),
      imageInformation: pulumi.decodeInput(
        map['imageInformation'],
        (value) =>
            pulumi.decodeObjectList(value, ImageInformationResponse.fromMap),
      ),
      isPartOfBaseConfiguration: pulumi.decodeInput(
        map['isPartOfBaseConfiguration'],
        pulumi.decodeBool,
      ),
      maximumQuantity: pulumi.decodeInput(
        map['maximumQuantity'],
        pulumi.decodeInt,
      ),
      minimumQuantity: pulumi.decodeInput(
        map['minimumQuantity'],
        pulumi.decodeInt,
      ),
      provisioningSupport: pulumi.decodeInput(
        map['provisioningSupport'],
        pulumi.decodeString,
      ),
      specifications: pulumi.decodeInput(
        map['specifications'],
        (value) =>
            pulumi.decodeObjectList(value, SpecificationResponse.fromMap),
      ),
      supportedTermCommitmentDurations: pulumi.decodeInput(
        map['supportedTermCommitmentDurations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
