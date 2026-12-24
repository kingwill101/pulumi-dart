// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InstanceTemplateSchedulingOnInstanceStopAction({
  /// Whether to discard local SSDs attached to the VM while terminating using `maxRunDuration`. Only supports `true` at this point.
  final pulumi.Input<bool?>? discardLocalSsd,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'discardLocalSsd': ?discardLocalSsd};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      discardLocalSsd: pulumi.decodeOptionalInput(
        map['discardLocalSsd'],
        pulumi.decodeBool,
      ),
    );
  }
}
