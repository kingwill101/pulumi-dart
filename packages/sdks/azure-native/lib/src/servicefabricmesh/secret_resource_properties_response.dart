// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes the properties of a secret resource.
class const SecretResourcePropertiesResponse({
  /// The type of the content stored in the secret value. The value of this property is opaque to Service Fabric. Once set, the value of this property cannot be changed.
  final pulumi.Input<String?>? contentType,

  /// User readable description of the secret.
  final pulumi.Input<String?>? description,

  /// Describes the kind of secret.
  /// Expected value is 'SecretResourceProperties'.
  required final pulumi.Input<String> kind,

  /// State of the resource.
  required final pulumi.Input<String> provisioningState,

  /// Status of the resource.
  required final pulumi.Input<String> status,

  /// Gives additional information about the current status of the secret.
  required final pulumi.Input<String> statusDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contentType': ?contentType,
      'description': ?description,
      'kind': kind,
      'provisioningState': provisioningState,
      'status': status,
      'statusDetails': statusDetails,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contentType: pulumi.decodeOptionalInput(
        map['contentType'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      statusDetails: pulumi.decodeInput(
        map['statusDetails'],
        pulumi.decodeString,
      ),
    );
  }
}
