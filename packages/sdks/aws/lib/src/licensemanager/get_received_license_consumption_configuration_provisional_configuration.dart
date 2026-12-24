// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetReceivedLicenseConsumptionConfigurationProvisionalConfiguration({
  /// Maximum time for the provisional configuration, in minutes.
  required final pulumi.Input<int> maxTimeToLiveInMinutes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'maxTimeToLiveInMinutes': maxTimeToLiveInMinutes};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxTimeToLiveInMinutes: pulumi.decodeInput(
        map['maxTimeToLiveInMinutes'],
        pulumi.decodeInt,
      ),
    );
  }
}
