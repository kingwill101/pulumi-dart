// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Site properties
class const SitePropertiesResponse({
  /// AddressResource ArmId of Site resource
  final pulumi.Input<String?>? addressResourceId,

  /// Description of Site resource
  final pulumi.Input<String?>? description,

  /// displayName of Site resource
  final pulumi.Input<String?>? displayName,

  /// Provisioning state of last operation
  required final pulumi.Input<String> provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressResourceId': ?addressResourceId,
      'description': ?description,
      'displayName': ?displayName,
      'provisioningState': provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressResourceId: pulumi.decodeOptionalInput(
        map['addressResourceId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
