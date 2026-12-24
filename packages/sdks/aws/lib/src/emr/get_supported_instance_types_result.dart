// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_supported_instance_types_supported_instance_type.dart';

/// Result data returned by getSupportedInstanceTypes.
class const GetSupportedInstanceTypesResult({
  final String? id,
  final String? region,
  final String? releaseLabel,

  /// List of supported instance types. See `supportedInstanceTypes` below.
  final List<GetSupportedInstanceTypesSupportedInstanceType>?
  supportedInstanceTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'region': ?region,
      'releaseLabel': ?releaseLabel,
      'supportedInstanceTypes': ?switch (supportedInstanceTypes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetSupportedInstanceTypesSupportedInstanceType,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      releaseLabel: pulumi.decodeOptional(
        map['releaseLabel'],
        pulumi.decodeString,
      ),
      supportedInstanceTypes: pulumi.decodeOptional(
        map['supportedInstanceTypes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSupportedInstanceTypesSupportedInstanceType.fromMap,
        ),
      ),
    );
  }
}
