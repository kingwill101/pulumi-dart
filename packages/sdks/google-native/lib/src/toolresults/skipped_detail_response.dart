// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Details for an outcome with a SKIPPED outcome summary.
class const SkippedDetailResponse({
  /// If the App doesn't support the specific API level.
  required final pulumi.Input<bool> incompatibleAppVersion,

  /// If the App doesn't run on the specific architecture, for example, x86.
  required final pulumi.Input<bool> incompatibleArchitecture,

  /// If the requested OS version doesn't run on the specific device model.
  required final pulumi.Input<bool> incompatibleDevice,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'incompatibleAppVersion': incompatibleAppVersion,
      'incompatibleArchitecture': incompatibleArchitecture,
      'incompatibleDevice': incompatibleDevice,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      incompatibleAppVersion: pulumi.decodeInput(
        map['incompatibleAppVersion'],
        pulumi.decodeBool,
      ),
      incompatibleArchitecture: pulumi.decodeInput(
        map['incompatibleArchitecture'],
        pulumi.decodeBool,
      ),
      incompatibleDevice: pulumi.decodeInput(
        map['incompatibleDevice'],
        pulumi.decodeBool,
      ),
    );
  }
}
