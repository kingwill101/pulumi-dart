// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ResourceDataSyncS3DestinationDestinationDataSharing({
  /// Data sharing type.
  /// Only `Organization` is supported.
  final pulumi.Input<String?>? destinationDataSharingType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationDataSharingType': ?destinationDataSharingType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationDataSharingType: pulumi.decodeOptionalInput(
        map['destinationDataSharingType'],
        pulumi.decodeString,
      ),
    );
  }
}
