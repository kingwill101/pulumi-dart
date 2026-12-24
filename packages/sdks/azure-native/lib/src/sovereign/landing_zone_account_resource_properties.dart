// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties of landing zone account resource type.
class const LandingZoneAccountResourceProperties({
  /// The storage account that will host the generated infrastructure as code (IaC) for a landing zone deployment.
  required final pulumi.Input<String> storageAccount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'storageAccount': storageAccount};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      storageAccount: pulumi.decodeInput(
        map['storageAccount'],
        pulumi.decodeString,
      ),
    );
  }
}
