// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'adv_security_object_model_response.dart';

/// Result data returned by listLocalRulestackAdvancedSecurityObjects.
class const ListLocalRulestackAdvancedSecurityObjectsResult({
  /// next link
  final String? nextLink,

  /// response value
  final AdvSecurityObjectModelResponse? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'nextLink': ?nextLink, 'value': ?value?.toMap()};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nextLink: pulumi.decodeOptional(map['nextLink'], pulumi.decodeString),
      value: pulumi.decodeNullableObject(
        map['value'],
        AdvSecurityObjectModelResponse.fromMap,
      ),
    );
  }
}
