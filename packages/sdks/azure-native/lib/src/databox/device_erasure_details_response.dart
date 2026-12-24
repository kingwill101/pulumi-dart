// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Device erasure details with erasure completion status and erasureordestructionlog sas key
class const DeviceErasureDetailsResponse({
  /// Holds the device erasure completion status
  required final pulumi.Input<String> deviceErasureStatus,

  /// Shared access key to download cleanup or destruction certificate for device
  required final pulumi.Input<String> erasureOrDestructionCertificateSasKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deviceErasureStatus': deviceErasureStatus,
      'erasureOrDestructionCertificateSasKey':
          erasureOrDestructionCertificateSasKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deviceErasureStatus: pulumi.decodeInput(
        map['deviceErasureStatus'],
        pulumi.decodeString,
      ),
      erasureOrDestructionCertificateSasKey: pulumi.decodeInput(
        map['erasureOrDestructionCertificateSasKey'],
        pulumi.decodeString,
      ),
    );
  }
}
