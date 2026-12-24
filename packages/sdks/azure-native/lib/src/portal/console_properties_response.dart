// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Cloud shell console properties.
class const ConsolePropertiesResponse({
  /// The operating system type of the cloud shell.
  required final pulumi.Input<String> osType,

  /// Provisioning state of the console.
  required final pulumi.Input<String> provisioningState,

  /// Uri of the console.
  required final pulumi.Input<String> uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'osType': osType,
      'provisioningState': provisioningState,
      'uri': uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      osType: pulumi.decodeInput(map['osType'], pulumi.decodeString),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
    );
  }
}
