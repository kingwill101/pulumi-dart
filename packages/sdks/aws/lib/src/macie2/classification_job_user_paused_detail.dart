// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClassificationJobUserPausedDetail({
  /// Date and time, in UTC and extended RFC 3339 format, when the job or job run will expire and be cancelled if it isn't resumed.
  final pulumi.Input<String?>? jobExpiresAt,

  /// ARN of the AWS Health event that Macie sent to notify of the job or job run's imminent expiration.
  final pulumi.Input<String?>? jobImminentExpirationHealthEventArn,

  /// Date and time, in UTC and extended RFC 3339 format, when the job was paused.
  final pulumi.Input<String?>? jobPausedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'jobExpiresAt': ?jobExpiresAt,
      'jobImminentExpirationHealthEventArn':
          ?jobImminentExpirationHealthEventArn,
      'jobPausedAt': ?jobPausedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jobExpiresAt: pulumi.decodeOptionalInput(
        map['jobExpiresAt'],
        pulumi.decodeString,
      ),
      jobImminentExpirationHealthEventArn: pulumi.decodeOptionalInput(
        map['jobImminentExpirationHealthEventArn'],
        pulumi.decodeString,
      ),
      jobPausedAt: pulumi.decodeOptionalInput(
        map['jobPausedAt'],
        pulumi.decodeString,
      ),
    );
  }
}
