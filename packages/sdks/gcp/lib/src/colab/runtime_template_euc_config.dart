// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RuntimeTemplateEucConfig({
  /// Disable end user credential access for the runtime.
  final pulumi.Input<bool?>? eucDisabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'eucDisabled': ?eucDisabled};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eucDisabled: pulumi.decodeOptionalInput(
        map['eucDisabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
