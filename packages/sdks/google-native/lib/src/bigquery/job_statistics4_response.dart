// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const JobStatistics4Response({
  /// Number of files per destination URI or URI pattern specified in the extract configuration. These values will be in the same order as the URIs specified in the 'destinationUris' field.
  required final pulumi.Input<List<String>> destinationUriFileCounts,

  /// Number of user bytes extracted into the result. This is the byte count as computed by BigQuery for billing purposes.
  required final pulumi.Input<String> inputBytes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationUriFileCounts': destinationUriFileCounts,
      'inputBytes': inputBytes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationUriFileCounts: pulumi.decodeInput(
        map['destinationUriFileCounts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      inputBytes: pulumi.decodeInput(map['inputBytes'], pulumi.decodeString),
    );
  }
}
