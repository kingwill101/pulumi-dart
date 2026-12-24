// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the login configuration for Runtime
class const RuntimeAccessConfigResponse({
  /// The type of access mode this instance.
  required final pulumi.Input<String> accessType,

  /// The proxy endpoint that is used to access the runtime.
  required final pulumi.Input<String> proxyUri,

  /// The owner of this runtime after creation. Format: `alias@example.com` Currently supports one owner only.
  required final pulumi.Input<String> runtimeOwner,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessType': accessType,
      'proxyUri': proxyUri,
      'runtimeOwner': runtimeOwner,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessType: pulumi.decodeInput(map['accessType'], pulumi.decodeString),
      proxyUri: pulumi.decodeInput(map['proxyUri'], pulumi.decodeString),
      runtimeOwner: pulumi.decodeInput(
        map['runtimeOwner'],
        pulumi.decodeString,
      ),
    );
  }
}
