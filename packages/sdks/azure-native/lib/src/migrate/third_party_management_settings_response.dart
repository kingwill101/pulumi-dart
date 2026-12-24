// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Third Party Management settings.
class const ThirdPartyManagementSettingsResponse({
  /// License Cost.
  required final pulumi.Input<double> licenseCost,

  /// Support Cost.
  required final pulumi.Input<double> supportCost,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'licenseCost': licenseCost,
      'supportCost': supportCost,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      licenseCost: pulumi.decodeInput(map['licenseCost'], pulumi.decodeNumber),
      supportCost: pulumi.decodeInput(map['supportCost'], pulumi.decodeNumber),
    );
  }
}
