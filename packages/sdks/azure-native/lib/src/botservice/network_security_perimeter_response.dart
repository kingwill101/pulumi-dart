// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Information about Network Security Perimeter
class const NetworkSecurityPerimeterResponse({
  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  required final pulumi.Input<String> id,

  /// Location of the Network Security Perimeter
  final pulumi.Input<String?>? location,

  /// Guid of the Network Security Perimeter
  final pulumi.Input<String?>? perimeterGuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'location': ?location,
      'perimeterGuid': ?perimeterGuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      perimeterGuid: pulumi.decodeOptionalInput(
        map['perimeterGuid'],
        pulumi.decodeString,
      ),
    );
  }
}
