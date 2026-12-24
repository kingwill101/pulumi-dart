// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of UserPausedDetails
class const UserPausedDetailsResponse({
  /// &lt;p&gt;The date and time, in UTC and extended ISO 8601 format, when the job or job run will expire and be cancelled if you don't resume it first.&lt;/p&gt;
  final pulumi.Input<String?>? jobExpiresAt,

  /// &lt;p&gt;The Amazon Resource Name (ARN) of the Health event that Amazon Macie sent to notify you of the job or job run's pending expiration and cancellation. This value is null if a job has been paused for less than 23 days.&lt;/p&gt;
  final pulumi.Input<String?>? jobImminentExpirationHealthEventArn,

  /// &lt;p&gt;The date and time, in UTC and extended ISO 8601 format, when you paused the job.&lt;/p&gt;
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
