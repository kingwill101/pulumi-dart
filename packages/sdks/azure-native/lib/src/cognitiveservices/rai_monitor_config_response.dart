// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Cognitive Services Rai Monitor Config.
class const RaiMonitorConfigResponse({
  /// The storage resource Id.
  final pulumi.Input<String?>? adxStorageResourceId,

  /// The identity client Id to access the storage.
  final pulumi.Input<String?>? identityClientId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adxStorageResourceId': ?adxStorageResourceId,
      'identityClientId': ?identityClientId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adxStorageResourceId: pulumi.decodeOptionalInput(
        map['adxStorageResourceId'],
        pulumi.decodeString,
      ),
      identityClientId: pulumi.decodeOptionalInput(
        map['identityClientId'],
        pulumi.decodeString,
      ),
    );
  }
}
