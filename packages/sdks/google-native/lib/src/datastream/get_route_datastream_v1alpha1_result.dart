// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getRoute.
class const GetRouteDatastreamV1alpha1Result({
  /// The create time of the resource.
  final String? createTime,

  /// Destination address for connection
  final String? destinationAddress,

  /// Destination port for connection
  final int? destinationPort,

  /// Display name.
  final String? displayName,

  /// Labels.
  final Map<String, String>? labels,

  /// The resource's name.
  final String? name,

  /// The update time of the resource.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'destinationAddress': ?destinationAddress,
      'destinationPort': ?destinationPort,
      'displayName': ?displayName,
      'labels': ?labels,
      'name': ?name,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      destinationAddress: pulumi.decodeOptional(
        map['destinationAddress'],
        pulumi.decodeString,
      ),
      destinationPort: pulumi.decodeOptional(
        map['destinationPort'],
        pulumi.decodeInt,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
