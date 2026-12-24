// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes HttpsTrigger, could be used to connect web hooks to function.
class const HttpsTriggerResponse({
  /// The security level for the function.
  required final pulumi.Input<String> securityLevel,

  /// The deployed url for the function.
  required final pulumi.Input<String> url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'securityLevel': securityLevel, 'url': url};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      securityLevel: pulumi.decodeInput(
        map['securityLevel'],
        pulumi.decodeString,
      ),
      url: pulumi.decodeInput(map['url'], pulumi.decodeString),
    );
  }
}
