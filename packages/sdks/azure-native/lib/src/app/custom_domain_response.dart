// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Custom Domain of a Container App
class const CustomDomainResponse({
  /// Custom Domain binding type.
  final pulumi.Input<String?>? bindingType,

  /// Resource Id of the Certificate to be bound to this hostname. Must exist in the Managed Environment.
  final pulumi.Input<String?>? certificateId,

  /// Hostname.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bindingType': ?bindingType,
      'certificateId': ?certificateId,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bindingType: pulumi.decodeOptionalInput(
        map['bindingType'],
        pulumi.decodeString,
      ),
      certificateId: pulumi.decodeOptionalInput(
        map['certificateId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
