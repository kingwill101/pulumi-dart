// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Details of the Azure resource that was assessed
class const AzureResourceDetails({
  /// The platform where the assessed resource resides
  /// Expected value is 'Azure'.
  required final pulumi.Input<String> source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'source': source};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(source: pulumi.decodeInput(map['source'], pulumi.decodeString));
  }
}
