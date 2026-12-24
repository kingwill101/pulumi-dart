// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_store_content_config.dart';
import 'data_store_industry_vertical.dart';
import 'data_store_solution_types_item.dart';

/// {@template pulumi_discoveryengine_v1alpha_data_store_args_doc}
/// The set of arguments for DataStore.
/// {@endtemplate}
/// {@macro pulumi_discoveryengine_v1alpha_data_store_args_doc}
class const DataStoreArgs({
  required final pulumi.Input<String> collectionId,

  /// Immutable. The content config of the data store. If this field is unset, the server behavior defaults to ContentConfig.NO_CONTENT.
  final pulumi.Input<DataStoreContentConfig?>? contentConfig,

  /// A boolean flag indicating whether user want to directly create an advanced data store for site search. If the data store is not configured as site search (GENERIC vertical and PUBLIC_WEBSITE content_config), this flag will be ignored.
  final pulumi.Input<bool?>? createAdvancedSiteSearch,

  /// Required. The ID to use for the DataStore, which will become the final component of the DataStore's resource name. This field must conform to [RFC-1034](https://tools.ietf.org/html/rfc1034) standard with a length limit of 63 characters. Otherwise, an INVALID_ARGUMENT error is returned.
  required final pulumi.Input<String> dataStoreId,

  /// The data store display name. This field must be a UTF-8 encoded string with a length limit of 128 characters. Otherwise, an INVALID_ARGUMENT error is returned.
  required final pulumi.Input<String> displayName,

  /// Immutable. The industry vertical that the data store registers.
  final pulumi.Input<DataStoreIndustryVertical?>? industryVertical,
  final pulumi.Input<String?>? location,

  /// Immutable. The full resource name of the data store. Format: `projects/{project}/locations/{location}/collections/{collection_id}/dataStores/{data_store_id}`. This field must be a UTF-8 encoded string with a length limit of 1024 characters.
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,

  /// The solutions that the data store enrolls. Available solutions for each industry_vertical: * `MEDIA`: `SOLUTION_TYPE_RECOMMENDATION` and `SOLUTION_TYPE_SEARCH`. * `SITE_SEARCH`: `SOLUTION_TYPE_SEARCH` is automatically enrolled. Other solutions cannot be enrolled.
  final pulumi.Input<List<DataStoreSolutionTypesItem>?>? solutionTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'collectionId': collectionId,
      'contentConfig':
          ?pulumi.Input.mapOptionalInputValue<DataStoreContentConfig, String>(
            contentConfig,
            (value) => value.wireValue,
          ),
      'createAdvancedSiteSearch': ?createAdvancedSiteSearch,
      'dataStoreId': dataStoreId,
      'displayName': displayName,
      'industryVertical':
          ?pulumi.Input.mapOptionalInputValue<
            DataStoreIndustryVertical,
            String
          >(industryVertical, (value) => value.wireValue),
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'solutionTypes':
          ?pulumi.Input.mapOptionalInputValue<
            List<DataStoreSolutionTypesItem>,
            List<String>
          >(
            solutionTypes,
            (value) =>
                pulumi.Input.encodeList<DataStoreSolutionTypesItem, String>(
                  value,
                  (value) => value.wireValue,
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      collectionId: pulumi.decodeInput(
        map['collectionId'],
        pulumi.decodeString,
      ),
      contentConfig: pulumi.decodeEnumOptionalInput(
        map['contentConfig'],
        DataStoreContentConfig.fromValue,
      ),
      createAdvancedSiteSearch: pulumi.decodeOptionalInput(
        map['createAdvancedSiteSearch'],
        pulumi.decodeBool,
      ),
      dataStoreId: pulumi.decodeInput(map['dataStoreId'], pulumi.decodeString),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      industryVertical: pulumi.decodeEnumOptionalInput(
        map['industryVertical'],
        DataStoreIndustryVertical.fromValue,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      solutionTypes: pulumi.decodeOptionalInput(
        map['solutionTypes'],
        (value) =>
            pulumi.decodeEnumList(value, DataStoreSolutionTypesItem.fromValue),
      ),
    );
  }
}
