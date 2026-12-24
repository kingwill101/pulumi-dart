// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_services_type_list_response.dart';

/// Result data returned by listGlobalRulestackSecurityServices.
class const ListGlobalRulestackSecurityServicesResult({
  /// next link
  final String? nextLink,

  /// response value
  final SecurityServicesTypeListResponse? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'nextLink': ?nextLink, 'value': ?value?.toMap()};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nextLink: pulumi.decodeOptional(map['nextLink'], pulumi.decodeString),
      value: pulumi.decodeNullableObject(
        map['value'],
        SecurityServicesTypeListResponse.fromMap,
      ),
    );
  }
}
