// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_storage_box_types_storage_box_type.dart';

/// Result data returned by getStorageBoxTypes.
class const GetStorageBoxTypesResult({
  final List<GetStorageBoxTypesStorageBoxType>? storageBoxTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'storageBoxTypes': ?switch (storageBoxTypes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetStorageBoxTypesStorageBoxType,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      storageBoxTypes: pulumi.decodeOptional(
        map['storageBoxTypes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetStorageBoxTypesStorageBoxType.fromMap,
        ),
      ),
    );
  }
}
