// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Cloud shell properties for creating a console.
class const ConsoleCreateProperties({
  /// The operating system type of the cloud shell.
  required final pulumi.Input<dynamic> osType,

  /// Provisioning state of the console.
  final pulumi.Input<dynamic>? provisioningState,

  /// Uri of the console.
  final pulumi.Input<String?>? uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'osType': osType,
      'provisioningState': ?provisioningState,
      'uri': ?uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      osType: pulumi.decodeInput(map['osType'], (value) => value),
      provisioningState: pulumi.decodeOptionalInput(
        map['provisioningState'],
        (value) => value,
      ),
      uri: pulumi.decodeOptionalInput(map['uri'], pulumi.decodeString),
    );
  }
}
