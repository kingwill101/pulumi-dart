// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'status_response.dart';

/// Result data returned by getProductSet.
class const GetProductSetResult({
  /// The user-provided name for this ProductSet. Must not be empty. Must be at most 4096 characters long.
  final String? displayName,

  /// If there was an error with indexing the product set, the field is populated. This field is ignored when creating a ProductSet.
  final StatusResponse? indexError,

  /// The time at which this ProductSet was last indexed. Query results will reflect all updates before this time. If this ProductSet has never been indexed, this timestamp is the default value "1970-01-01T00:00:00Z". This field is ignored when creating a ProductSet.
  final String? indexTime,

  /// The resource name of the ProductSet. Format is: `projects/PROJECT_ID/locations/LOC_ID/productSets/PRODUCT_SET_ID`. This field is ignored when creating a ProductSet.
  final String? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'indexError': ?indexError?.toMap(),
      'indexTime': ?indexTime,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      indexError: pulumi.decodeNullableObject(
        map['indexError'],
        StatusResponse.fromMap,
      ),
      indexTime: pulumi.decodeOptional(map['indexTime'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
    );
  }
}
