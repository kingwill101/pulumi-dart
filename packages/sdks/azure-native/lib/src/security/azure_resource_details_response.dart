// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Details of the Azure resource that was assessed
class const AzureResourceDetailsResponse({
  /// Azure resource Id of the assessed resource
  required final pulumi.Input<String> id,

  /// The platform where the assessed resource resides
  /// Expected value is 'Azure'.
  required final pulumi.Input<String> source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': id, 'source': source};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      source: pulumi.decodeInput(map['source'], pulumi.decodeString),
    );
  }
}
