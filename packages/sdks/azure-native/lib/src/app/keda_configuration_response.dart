// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration properties Keda component
class const KedaConfigurationResponse({
  /// The version of Keda
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'version': version};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
