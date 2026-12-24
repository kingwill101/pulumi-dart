// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// This field is only present if Strata Cloud Manager is managing the policy for this firewall
class const StrataCloudManagerConfigResponse({
  /// Strata Cloud Manager name which is intended to manage the policy for this firewall.
  required final pulumi.Input<String> cloudManagerName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cloudManagerName': cloudManagerName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudManagerName: pulumi.decodeInput(
        map['cloudManagerName'],
        pulumi.decodeString,
      ),
    );
  }
}
