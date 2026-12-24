// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AvailableUpgradeResponse({
  /// The version lifecycle indicator.
  required final pulumi.Input<String> availabilityLifecycle,

  /// The version available for upgrading.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityLifecycle': availabilityLifecycle,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityLifecycle: pulumi.decodeInput(
        map['availabilityLifecycle'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
