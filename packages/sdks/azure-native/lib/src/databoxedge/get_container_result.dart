// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'refresh_details_response.dart';
import 'system_data_response.dart';

/// Result data returned by getContainer.
class const GetContainerResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Current status of the container.
  final String? containerStatus,

  /// The UTC time when container got created.
  final String? createdDateTime,

  /// DataFormat for Container
  final String? dataFormat,

  /// The path ID that uniquely identifies the object.
  final String? id,

  /// The object name.
  final String? name,

  /// Details of the refresh job on this container.
  final RefreshDetailsResponse? refreshDetails,

  /// Metadata pertaining to creation and last modification of Container
  final SystemDataResponse? systemData,

  /// The hierarchical type of the object.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'containerStatus': ?containerStatus,
      'createdDateTime': ?createdDateTime,
      'dataFormat': ?dataFormat,
      'id': ?id,
      'name': ?name,
      'refreshDetails': ?refreshDetails?.toMap(),
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      containerStatus: pulumi.decodeOptional(
        map['containerStatus'],
        pulumi.decodeString,
      ),
      createdDateTime: pulumi.decodeOptional(
        map['createdDateTime'],
        pulumi.decodeString,
      ),
      dataFormat: pulumi.decodeOptional(map['dataFormat'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      refreshDetails: pulumi.decodeNullableObject(
        map['refreshDetails'],
        RefreshDetailsResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
