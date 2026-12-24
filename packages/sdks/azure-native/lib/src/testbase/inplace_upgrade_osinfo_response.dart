// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'os_properties_response.dart';

/// Specifies the baseline os and target os for in-place upgrade tests.
class const InplaceUpgradeOSInfoResponse({
  /// Specifies the baseline os for in-place upgrade tests.
  final pulumi.Input<OsPropertiesResponse?>? baselineOS,

  /// Specifies the target os for in-place upgrade tests.
  final pulumi.Input<String?>? targetOS,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'baselineOS':
          ?pulumi.Input.mapOptionalInputValue<
            OsPropertiesResponse,
            Map<String, dynamic>
          >(baselineOS, (value) => value.toMap()),
      'targetOS': ?targetOS,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      baselineOS: pulumi.decodeOptionalObjectInput(
        map['baselineOS'],
        OsPropertiesResponse.fromMap,
      ),
      targetOS: pulumi.decodeOptionalInput(
        map['targetOS'],
        pulumi.decodeString,
      ),
    );
  }
}
