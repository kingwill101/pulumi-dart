// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkloadWorkloadPropertyExtendedMetadataValue({
  /// (Output)
  /// The resource name for the Extended Metadata Schema.
  final pulumi.Input<String?>? extendedMetadataSchema,

  /// (Output)
  /// The metadata contents as a JSON string.
  final pulumi.Input<String?>? metadataStruct,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'extendedMetadataSchema': ?extendedMetadataSchema,
      'metadataStruct': ?metadataStruct,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      extendedMetadataSchema: pulumi.decodeOptionalInput(
        map['extendedMetadataSchema'],
        pulumi.decodeString,
      ),
      metadataStruct: pulumi.decodeOptionalInput(
        map['metadataStruct'],
        pulumi.decodeString,
      ),
    );
  }
}
