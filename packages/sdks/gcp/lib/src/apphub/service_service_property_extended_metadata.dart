// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_service_property_extended_metadata_value.dart';

class const ServiceServicePropertyExtendedMetadata({
  /// (Output)
  /// The key of the extended metadata.
  final pulumi.Input<String?>? key,

  /// (Output)
  /// The value of the extended metadata.
  /// Structure is documented below.
  final pulumi.Input<List<ServiceServicePropertyExtendedMetadataValue>?>?
  values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'key': ?key,
      'values':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceServicePropertyExtendedMetadataValue>,
            List<Map<String, dynamic>>
          >(
            values,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceServicePropertyExtendedMetadataValue,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
      values: pulumi.decodeOptionalInput(
        map['values'],
        (value) => pulumi.decodeObjectList(
          value,
          ServiceServicePropertyExtendedMetadataValue.fromMap,
        ),
      ),
    );
  }
}
