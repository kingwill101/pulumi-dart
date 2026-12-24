// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainCreate({
  final pulumi.Input<bool?>? autodestroy,
  final pulumi.Input<bool?>? bypassCache,
  final pulumi.Input<bool?>? forceBoot,
  final pulumi.Input<bool?>? paused,
  final pulumi.Input<bool?>? resetNvram,
  final pulumi.Input<bool?>? validate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autodestroy': ?autodestroy,
      'bypassCache': ?bypassCache,
      'forceBoot': ?forceBoot,
      'paused': ?paused,
      'resetNvram': ?resetNvram,
      'validate': ?validate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autodestroy: pulumi.decodeOptionalInput(
        map['autodestroy'],
        pulumi.decodeBool,
      ),
      bypassCache: pulumi.decodeOptionalInput(
        map['bypassCache'],
        pulumi.decodeBool,
      ),
      forceBoot: pulumi.decodeOptionalInput(
        map['forceBoot'],
        pulumi.decodeBool,
      ),
      paused: pulumi.decodeOptionalInput(map['paused'], pulumi.decodeBool),
      resetNvram: pulumi.decodeOptionalInput(
        map['resetNvram'],
        pulumi.decodeBool,
      ),
      validate: pulumi.decodeOptionalInput(map['validate'], pulumi.decodeBool),
    );
  }
}
