// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RecorderRecordingModeRecordingModeOverride({
  /// A description you provide of the override.
  final pulumi.Input<String?>? description,

  /// The recording frequency for the resources in the override block. `CONTINUOUS` or `DAILY`.
  required final pulumi.Input<String> recordingFrequency,

  /// A list that specifies the types of AWS resources for which the override applies to.  See [restrictions in the AWS Docs](https://docs.aws.amazon.com/config/latest/APIReference/API_RecordingModeOverride.html)
  required final pulumi.Input<List<String>> resourceTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'recordingFrequency': recordingFrequency,
      'resourceTypes': resourceTypes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      recordingFrequency: pulumi.decodeInput(
        map['recordingFrequency'],
        pulumi.decodeString,
      ),
      resourceTypes: pulumi.decodeInput(
        map['resourceTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
