// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const JobStatistics3Response({
  /// The number of bad records encountered. Note that if the job has failed because of more bad records encountered than the maximum allowed in the load job configuration, then this number can be less than the total number of bad records present in the input data.
  required final pulumi.Input<String> badRecords,

  /// Number of bytes of source data in a load job.
  required final pulumi.Input<String> inputFileBytes,

  /// Number of source files in a load job.
  required final pulumi.Input<String> inputFiles,

  /// Size of the loaded data in bytes. Note that while a load job is in the running state, this value may change.
  required final pulumi.Input<String> outputBytes,

  /// Number of rows imported in a load job. Note that while an import job is in the running state, this value may change.
  required final pulumi.Input<String> outputRows,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'badRecords': badRecords,
      'inputFileBytes': inputFileBytes,
      'inputFiles': inputFiles,
      'outputBytes': outputBytes,
      'outputRows': outputRows,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      badRecords: pulumi.decodeInput(map['badRecords'], pulumi.decodeString),
      inputFileBytes: pulumi.decodeInput(
        map['inputFileBytes'],
        pulumi.decodeString,
      ),
      inputFiles: pulumi.decodeInput(map['inputFiles'], pulumi.decodeString),
      outputBytes: pulumi.decodeInput(map['outputBytes'], pulumi.decodeString),
      outputRows: pulumi.decodeInput(map['outputRows'], pulumi.decodeString),
    );
  }
}
