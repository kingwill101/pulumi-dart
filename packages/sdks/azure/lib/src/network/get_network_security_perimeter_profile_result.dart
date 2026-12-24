// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getNetworkSecurityPerimeterProfile.
class const GetNetworkSecurityPerimeterProfileResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,
  final String? networkSecurityPerimeterId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'name': ?name,
      'networkSecurityPerimeterId': ?networkSecurityPerimeterId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkSecurityPerimeterId: pulumi.decodeOptional(
        map['networkSecurityPerimeterId'],
        pulumi.decodeString,
      ),
    );
  }
}
