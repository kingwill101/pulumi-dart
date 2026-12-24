// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'reference_data_set_key_property.dart';

/// {@template pulumi_timeseriesinsights_reference_data_set_args_doc}
/// The set of arguments for ReferenceDataSet.
/// {@endtemplate}
/// {@macro pulumi_timeseriesinsights_reference_data_set_args_doc}
class const ReferenceDataSetArgs({
  /// The reference data set key comparison behavior can be set using this property. By default, the value is 'Ordinal' - which means case sensitive key comparison will be performed while joining reference data with events or while adding new reference data. When 'OrdinalIgnoreCase' is set, case insensitive comparison will be used.
  final pulumi.Input<dynamic>? dataStringComparisonBehavior,

  /// The name of the Time Series Insights environment associated with the specified resource group.
  required final pulumi.Input<String> environmentName,

  /// The list of key properties for the reference data set.
  required final pulumi.Input<List<ReferenceDataSetKeyProperty>> keyProperties,

  /// The location of the resource.
  final pulumi.Input<String?>? location,

  /// Name of the reference data set.
  final pulumi.Input<String?>? referenceDataSetName,

  /// Name of an Azure Resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// Key-value pairs of additional properties for the resource.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataStringComparisonBehavior': ?dataStringComparisonBehavior,
      'environmentName': environmentName,
      'keyProperties':
          pulumi.Input.mapInputValue<
            List<ReferenceDataSetKeyProperty>,
            List<Map<String, dynamic>>
          >(
            keyProperties,
            (value) =>
                pulumi.Input.encodeList<
                  ReferenceDataSetKeyProperty,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'location': ?location,
      'referenceDataSetName': ?referenceDataSetName,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataStringComparisonBehavior: pulumi.decodeOptionalInput(
        map['dataStringComparisonBehavior'],
        (value) => value,
      ),
      environmentName: pulumi.decodeInput(
        map['environmentName'],
        pulumi.decodeString,
      ),
      keyProperties: pulumi.decodeInput(
        map['keyProperties'],
        (value) =>
            pulumi.decodeObjectList(value, ReferenceDataSetKeyProperty.fromMap),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      referenceDataSetName: pulumi.decodeOptionalInput(
        map['referenceDataSetName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
