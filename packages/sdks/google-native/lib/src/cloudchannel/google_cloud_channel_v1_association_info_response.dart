// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Association links that an entitlement has to other entitlements.
class const GoogleCloudChannelV1AssociationInfoResponse({
  /// The name of the base entitlement, for which this entitlement is an add-on.
  required final pulumi.Input<String> baseEntitlement,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'baseEntitlement': baseEntitlement};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      baseEntitlement: pulumi.decodeInput(
        map['baseEntitlement'],
        pulumi.decodeString,
      ),
    );
  }
}
