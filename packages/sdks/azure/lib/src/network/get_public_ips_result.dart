// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_public_ips_public_ip.dart';

/// Result data returned by getPublicIPs.
class const GetPublicIPsResult({
  final String? allocationType,
  final String? attachmentStatus,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? namePrefix,

  /// A List of `publicIps` blocks as defined below filtered by the criteria above.
  final List<GetPublicIPsPublicIp>? publicIps,
  final String? resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocationType': ?allocationType,
      'attachmentStatus': ?attachmentStatus,
      'id': ?id,
      'namePrefix': ?namePrefix,
      'publicIps': ?switch (publicIps) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetPublicIPsPublicIp, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'resourceGroupName': ?resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocationType: pulumi.decodeOptional(
        map['allocationType'],
        pulumi.decodeString,
      ),
      attachmentStatus: pulumi.decodeOptional(
        map['attachmentStatus'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      namePrefix: pulumi.decodeOptional(map['namePrefix'], pulumi.decodeString),
      publicIps: pulumi.decodeOptional(
        map['publicIps'],
        (value) => pulumi.decodeObjectList(value, GetPublicIPsPublicIp.fromMap),
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
