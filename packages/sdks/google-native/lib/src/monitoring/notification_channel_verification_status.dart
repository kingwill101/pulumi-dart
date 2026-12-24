import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates whether this channel has been verified or not. On a ListNotificationChannels or GetNotificationChannel operation, this field is expected to be populated.If the value is UNVERIFIED, then it indicates that the channel is non-functioning (it both requires verification and lacks verification); otherwise, it is assumed that the channel works.If the channel is neither VERIFIED nor UNVERIFIED, it implies that the channel is of a type that does not require verification or that this specific channel has been exempted from verification because it was created prior to verification being required for channels of this type.This field cannot be modified using a standard UpdateNotificationChannel operation. To change the value of this field, you must call VerifyNotificationChannel.
enum NotificationChannelVerificationStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  verificationStatusUnspecified("VERIFICATION_STATUS_UNSPECIFIED"),
  unverified("UNVERIFIED"),
  verified("VERIFIED");

  static NotificationChannelVerificationStatus fromValue(String value) =>
      switch (value) {
        "VERIFICATION_STATUS_UNSPECIFIED" => .verificationStatusUnspecified,
        "UNVERIFIED" => .unverified,
        "VERIFIED" => .verified,
        _ => throw ArgumentError(
          'Unknown NotificationChannelVerificationStatus value: $value',
        ),
      };
}
