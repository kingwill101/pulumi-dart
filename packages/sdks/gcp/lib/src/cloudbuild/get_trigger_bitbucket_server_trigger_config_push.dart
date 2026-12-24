// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetTriggerBitbucketServerTriggerConfigPush({
  /// Regex of branches to match.  Specify only one of branch or tag.
  required final pulumi.Input<String> branch,

  /// When true, only trigger a build if the revision regex does NOT match the gitRef regex.
  required final pulumi.Input<bool> invertRegex,

  /// Regex of tags to match.  Specify only one of branch or tag.
  required final pulumi.Input<String> tag,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'branch': branch,
      'invertRegex': invertRegex,
      'tag': tag,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      branch: pulumi.decodeInput(map['branch'], pulumi.decodeString),
      invertRegex: pulumi.decodeInput(map['invertRegex'], pulumi.decodeBool),
      tag: pulumi.decodeInput(map['tag'], pulumi.decodeString),
    );
  }
}
