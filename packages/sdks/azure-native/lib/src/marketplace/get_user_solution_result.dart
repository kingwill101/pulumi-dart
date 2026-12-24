// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'product_response.dart';
import 'system_data_response.dart';

/// Result data returned by getUserSolution.
class const GetUserSolutionResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,
  final String? displayName,

  /// The resource ID.
  final String? id,

  /// The name of the resource.
  final String? name,
  final List<ProductResponse>? products,

  /// Metadata pertaining to creation and last modification of the resource
  final SystemDataResponse? systemData,

  /// The type of the resource.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'displayName': ?displayName,
      'id': ?id,
      'name': ?name,
      'products': ?switch (products) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<ProductResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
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
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      products: pulumi.decodeOptional(
        map['products'],
        (value) => pulumi.decodeObjectList(value, ProductResponse.fromMap),
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
