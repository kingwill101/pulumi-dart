// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ConsoleProfile represents a console profile.
class const ConsoleProfileResponse({
  /// The URL to access the cluster console.
  required final pulumi.Input<String> url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'url': url};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(url: pulumi.decodeInput(map['url'], pulumi.decodeString));
  }
}
