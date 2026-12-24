// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ChannelCdiInputSpecification({
  /// Maximum CDI input resolution.
  required final pulumi.Input<String> resolution,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'resolution': resolution};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resolution: pulumi.decodeInput(map['resolution'], pulumi.decodeString),
    );
  }
}
