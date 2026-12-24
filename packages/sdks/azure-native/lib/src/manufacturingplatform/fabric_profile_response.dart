// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties related to Fabric
class const FabricProfileResponse({
  /// Azure Key Vault Uri
  required final pulumi.Input<String> keyUri,

  /// One Lake Path
  required final pulumi.Input<String> oneLakePath,

  /// URI of One Lake
  required final pulumi.Input<String> oneLakeUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyUri': keyUri,
      'oneLakePath': oneLakePath,
      'oneLakeUri': oneLakeUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyUri: pulumi.decodeInput(map['keyUri'], pulumi.decodeString),
      oneLakePath: pulumi.decodeInput(map['oneLakePath'], pulumi.decodeString),
      oneLakeUri: pulumi.decodeInput(map['oneLakeUri'], pulumi.decodeString),
    );
  }
}
