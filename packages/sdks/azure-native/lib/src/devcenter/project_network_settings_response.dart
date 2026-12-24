// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Network settings for the project.
class const ProjectNetworkSettingsResponse({
  /// Indicates whether pools in this Dev Center can use Microsoft Hosted Networks. Defaults to Enabled if not set.
  required final pulumi.Input<String> microsoftHostedNetworkEnableStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'microsoftHostedNetworkEnableStatus': microsoftHostedNetworkEnableStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      microsoftHostedNetworkEnableStatus: pulumi.decodeInput(
        map['microsoftHostedNetworkEnableStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
