// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The Defender for CSPM Docker Hub offering configurations
class const DefenderCspmDockerHubOfferingResponse({
  /// The offering description.
  required final pulumi.Input<String> description,

  /// The type of the security offering.
  /// Expected value is 'DefenderCspmDockerHub'.
  required final pulumi.Input<String> offeringType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'offeringType': offeringType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      offeringType: pulumi.decodeInput(
        map['offeringType'],
        pulumi.decodeString,
      ),
    );
  }
}
