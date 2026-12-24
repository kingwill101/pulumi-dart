// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Grafana security settings
class const SecurityResponse({
  /// Set to true to execute the CSRF check even if the login cookie is not in a request (default false).
  final pulumi.Input<bool?>? csrfAlwaysCheck,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'csrfAlwaysCheck': ?csrfAlwaysCheck};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      csrfAlwaysCheck: pulumi.decodeOptionalInput(
        map['csrfAlwaysCheck'],
        pulumi.decodeBool,
      ),
    );
  }
}
