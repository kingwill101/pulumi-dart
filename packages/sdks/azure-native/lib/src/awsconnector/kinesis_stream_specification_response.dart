// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of KinesisStreamSpecification
class const KinesisStreamSpecificationResponse({
  /// The precision for the time and date that the stream was created.
  final pulumi.Input<String?>? approximateCreationDateTimePrecision,

  /// The ARN for a specific Kinesis data stream. Length Constraints: Minimum length of 37. Maximum length of 1024.
  final pulumi.Input<String?>? streamArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'approximateCreationDateTimePrecision':
          ?approximateCreationDateTimePrecision,
      'streamArn': ?streamArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      approximateCreationDateTimePrecision: pulumi.decodeOptionalInput(
        map['approximateCreationDateTimePrecision'],
        pulumi.decodeString,
      ),
      streamArn: pulumi.decodeOptionalInput(
        map['streamArn'],
        pulumi.decodeString,
      ),
    );
  }
}
