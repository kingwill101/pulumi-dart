// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VectorsIndexMetadataConfiguration({
  /// List of non-filterable metadata keys.
  required final pulumi.Input<List<String>> nonFilterableMetadataKeys,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nonFilterableMetadataKeys': nonFilterableMetadataKeys,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nonFilterableMetadataKeys: pulumi.decodeInput(
        map['nonFilterableMetadataKeys'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
