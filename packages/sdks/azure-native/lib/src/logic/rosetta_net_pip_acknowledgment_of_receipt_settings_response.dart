// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The integration account RosettaNet ProcessConfiguration Acknowledgement settings.
class const RosettaNetPipAcknowledgmentOfReceiptSettingsResponse({
  /// The non-repudiation is required or not.
  required final pulumi.Input<bool> isNonRepudiationRequired,

  /// The time to acknowledge in seconds.
  required final pulumi.Input<int> timeToAcknowledgeInSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'isNonRepudiationRequired': isNonRepudiationRequired,
      'timeToAcknowledgeInSeconds': timeToAcknowledgeInSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isNonRepudiationRequired: pulumi.decodeInput(
        map['isNonRepudiationRequired'],
        pulumi.decodeBool,
      ),
      timeToAcknowledgeInSeconds: pulumi.decodeInput(
        map['timeToAcknowledgeInSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
