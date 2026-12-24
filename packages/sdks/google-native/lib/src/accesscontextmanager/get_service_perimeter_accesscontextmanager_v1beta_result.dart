// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_perimeter_config_response_accesscontextmanager_v1beta.dart';

/// Result data returned by getServicePerimeter.
class const GetServicePerimeterAccesscontextmanagerV1betaResult({
  /// Description of the `ServicePerimeter` and its use. Does not affect behavior.
  final String? description,

  /// Resource name for the `ServicePerimeter`. Format: `accessPolicies/{access_policy}/servicePerimeters/{service_perimeter}`. The `service_perimeter` component must begin with a letter, followed by alphanumeric characters or `_`. After you create a `ServicePerimeter`, you cannot change its `name`.
  final String? name,

  /// Perimeter type indicator. A single project is allowed to be a member of single regular perimeter, but multiple service perimeter bridges. A project cannot be a included in a perimeter bridge without being included in regular perimeter. For perimeter bridges, restricted/unrestricted service lists as well as access lists must be empty.
  final String? perimeterType,

  /// Current ServicePerimeter configuration. Specifies sets of resources, restricted/unrestricted services and access levels that determine perimeter content and boundaries.
  final ServicePerimeterConfigResponseAccesscontextmanagerV1beta? status,

  /// Human readable title. Must be unique within the Policy.
  final String? title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'name': ?name,
      'perimeterType': ?perimeterType,
      'status': ?status?.toMap(),
      'title': ?title,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      perimeterType: pulumi.decodeOptional(
        map['perimeterType'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeNullableObject(
        map['status'],
        ServicePerimeterConfigResponseAccesscontextmanagerV1beta.fromMap,
      ),
      title: pulumi.decodeOptional(map['title'], pulumi.decodeString),
    );
  }
}
