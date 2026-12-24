// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'customer_metadata_response.dart';

/// Result data returned by getMarkupRule.
class const GetMarkupRuleResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Customer information for the markup rule.
  final CustomerMetadataResponse? customerDetails,

  /// The description of the markup rule.
  final String? description,

  /// eTag of the resource. To handle concurrent update scenario, this field will be used to determine whether the user is updating the latest version or not.
  final String? eTag,

  /// Ending date of the markup rule.
  final String? endDate,

  /// Resource Id.
  final String? id,

  /// Resource name.
  final String? name,

  /// The markup percentage of the rule.
  final double? percentage,

  /// Starting date of the markup rule.
  final String? startDate,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'customerDetails': ?customerDetails?.toMap(),
      'description': ?description,
      'eTag': ?eTag,
      'endDate': ?endDate,
      'id': ?id,
      'name': ?name,
      'percentage': ?percentage,
      'startDate': ?startDate,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      customerDetails: pulumi.decodeNullableObject(
        map['customerDetails'],
        CustomerMetadataResponse.fromMap,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      eTag: pulumi.decodeOptional(map['eTag'], pulumi.decodeString),
      endDate: pulumi.decodeOptional(map['endDate'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      percentage: pulumi.decodeOptional(map['percentage'], pulumi.decodeNumber),
      startDate: pulumi.decodeOptional(map['startDate'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
