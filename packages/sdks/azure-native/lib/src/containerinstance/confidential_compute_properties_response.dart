// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties for confidential container group
class const ConfidentialComputePropertiesResponse({
  /// The base64 encoded confidential compute enforcement policy
  final pulumi.Input<String?>? ccePolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ccePolicy': ?ccePolicy};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ccePolicy: pulumi.decodeOptionalInput(
        map['ccePolicy'],
        pulumi.decodeString,
      ),
    );
  }
}
