// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetReceivedLicenseConsumptionConfigurationBorrowConfiguration({
  /// Indicates whether early check-ins are allowed.
  required final pulumi.Input<bool> allowEarlyCheckIn,

  /// Maximum time for the provisional configuration, in minutes.
  required final pulumi.Input<int> maxTimeToLiveInMinutes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowEarlyCheckIn': allowEarlyCheckIn,
      'maxTimeToLiveInMinutes': maxTimeToLiveInMinutes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowEarlyCheckIn: pulumi.decodeInput(
        map['allowEarlyCheckIn'],
        pulumi.decodeBool,
      ),
      maxTimeToLiveInMinutes: pulumi.decodeInput(
        map['maxTimeToLiveInMinutes'],
        pulumi.decodeInt,
      ),
    );
  }
}
