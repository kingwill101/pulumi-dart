// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_instance_type_offering_filter.dart';

/// Result data returned by getInstanceTypeOffering.
class const GetInstanceTypeOfferingResult({
  final List<GetInstanceTypeOfferingFilter>? filters,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// EC2 Instance Type.
  final String? instanceType,

  /// Identifier for the location.
  final String? location,
  final String? locationType,
  final List<String>? preferredInstanceTypes,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceTypeOfferingFilter,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'instanceType': ?instanceType,
      'location': ?location,
      'locationType': ?locationType,
      'preferredInstanceTypes': ?preferredInstanceTypes,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceTypeOfferingFilter.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      instanceType: pulumi.decodeOptional(
        map['instanceType'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      locationType: pulumi.decodeOptional(
        map['locationType'],
        pulumi.decodeString,
      ),
      preferredInstanceTypes: pulumi.decodeOptional(
        map['preferredInstanceTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
