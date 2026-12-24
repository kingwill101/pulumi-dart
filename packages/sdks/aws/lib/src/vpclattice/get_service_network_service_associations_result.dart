// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_service_network_service_associations_item.dart';

/// Result data returned by getServiceNetworkServiceAssociations.
class const GetServiceNetworkServiceAssociationsResult({
  /// List of objects containing Service Network Service Associations. Each object has the following attributes:
  final List<GetServiceNetworkServiceAssociationsItem>? items,
  final String? region,
  final String? serviceIdentifier,
  final String? serviceNetworkIdentifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'items': ?switch (items) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetServiceNetworkServiceAssociationsItem,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'region': ?region,
      'serviceIdentifier': ?serviceIdentifier,
      'serviceNetworkIdentifier': ?serviceNetworkIdentifier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      items: pulumi.decodeOptional(
        map['items'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceNetworkServiceAssociationsItem.fromMap,
        ),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      serviceIdentifier: pulumi.decodeOptional(
        map['serviceIdentifier'],
        pulumi.decodeString,
      ),
      serviceNetworkIdentifier: pulumi.decodeOptional(
        map['serviceNetworkIdentifier'],
        pulumi.decodeString,
      ),
    );
  }
}
