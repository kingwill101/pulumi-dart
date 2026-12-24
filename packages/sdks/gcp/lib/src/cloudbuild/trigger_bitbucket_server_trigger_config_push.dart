// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TriggerBitbucketServerTriggerConfigPush({
  /// Regex of branches to match.
  final pulumi.Input<String?>? branch,

  /// If true, only trigger a build if the revision regex does NOT match the gitRef regex.
  final pulumi.Input<bool?>? invertRegex,

  /// Regex of tags to match.
  final pulumi.Input<String?>? tag,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'branch': ?branch,
      'invertRegex': ?invertRegex,
      'tag': ?tag,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      branch: pulumi.decodeOptionalInput(map['branch'], pulumi.decodeString),
      invertRegex: pulumi.decodeOptionalInput(
        map['invertRegex'],
        pulumi.decodeBool,
      ),
      tag: pulumi.decodeOptionalInput(map['tag'], pulumi.decodeString),
    );
  }
}
