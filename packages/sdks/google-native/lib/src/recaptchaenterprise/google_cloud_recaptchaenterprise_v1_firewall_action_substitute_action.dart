// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A substitute action transparently serves a different page than the one requested.
class const GoogleCloudRecaptchaenterpriseV1FirewallActionSubstituteAction({
  /// Optional. The address to redirect to. The target is a relative path in the current host. Example: "/blog/404.html".
  final pulumi.Input<String?>? path,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'path': ?path};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
    );
  }
}
