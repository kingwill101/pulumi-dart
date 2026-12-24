// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes Az Resiliency status of Base resources
class const ResourceAzStatusResponse({
  /// Zone resiliency status details for the resource.
  required final pulumi.Input<String> details,

  /// VM Size name.
  required final pulumi.Input<bool> isZoneResilient,

  /// VM Size properties.
  required final pulumi.Input<String> resourceName,

  /// VM Size id.
  required final pulumi.Input<String> resourceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'details': details,
      'isZoneResilient': isZoneResilient,
      'resourceName': resourceName,
      'resourceType': resourceType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      details: pulumi.decodeInput(map['details'], pulumi.decodeString),
      isZoneResilient: pulumi.decodeInput(
        map['isZoneResilient'],
        pulumi.decodeBool,
      ),
      resourceName: pulumi.decodeInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
      resourceType: pulumi.decodeInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
    );
  }
}
