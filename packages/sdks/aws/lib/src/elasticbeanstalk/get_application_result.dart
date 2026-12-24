// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_application_appversion_lifecycle.dart';

/// Result data returned by getApplication.
class const GetApplicationResult({
  final GetApplicationAppversionLifecycle? appversionLifecycle,

  /// ARN of the application.
  final String? arn,

  /// Short description of the application
  final String? description,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appversionLifecycle': ?appversionLifecycle?.toMap(),
      'arn': ?arn,
      'description': ?description,
      'id': ?id,
      'name': ?name,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appversionLifecycle: pulumi.decodeNullableObject(
        map['appversionLifecycle'],
        GetApplicationAppversionLifecycle.fromMap,
      ),
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
