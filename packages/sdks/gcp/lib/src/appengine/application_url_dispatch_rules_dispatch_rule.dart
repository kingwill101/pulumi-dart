// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApplicationUrlDispatchRulesDispatchRule({
  /// Domain name to match against. The wildcard "*" is supported if specified before a period: "*.".
  /// Defaults to matching all domains: "*".
  final pulumi.Input<String?>? domain,

  /// Pathname within the host. Must start with a "/". A single "*" can be included at the end of the path.
  /// The sum of the lengths of the domain and path may not exceed 100 characters.
  required final pulumi.Input<String> path,

  /// Pathname within the host. Must start with a "/". A single "*" can be included at the end of the path.
  /// The sum of the lengths of the domain and path may not exceed 100 characters.
  required final pulumi.Input<String> service,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domain': ?domain,
      'path': path,
      'service': service,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domain: pulumi.decodeOptionalInput(map['domain'], pulumi.decodeString),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      service: pulumi.decodeInput(map['service'], pulumi.decodeString),
    );
  }
}
