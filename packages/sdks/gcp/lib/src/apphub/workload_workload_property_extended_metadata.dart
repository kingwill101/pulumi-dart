// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workload_workload_property_extended_metadata_value.dart';

class const WorkloadWorkloadPropertyExtendedMetadata({
  /// (Output)
  /// The key of the extended metadata.
  final pulumi.Input<String?>? key,

  /// (Output)
  /// The value of the extended metadata.
  /// Structure is documented below.
  final pulumi.Input<List<WorkloadWorkloadPropertyExtendedMetadataValue>?>?
  values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'key': ?key,
      'values':
          ?pulumi.Input.mapOptionalInputValue<
            List<WorkloadWorkloadPropertyExtendedMetadataValue>,
            List<Map<String, dynamic>>
          >(
            values,
            (value) =>
                pulumi.Input.encodeList<
                  WorkloadWorkloadPropertyExtendedMetadataValue,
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
          WorkloadWorkloadPropertyExtendedMetadataValue.fromMap,
        ),
      ),
    );
  }
}
