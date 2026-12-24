// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// APIServerProfile represents an API server profile.
class const APIServerProfileResponse({
  /// The IP of the cluster API server.
  required final pulumi.Input<String> ip,

  /// The URL to access the cluster API server.
  required final pulumi.Input<String> url,

  /// API server visibility.
  final pulumi.Input<String?>? visibility,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ip': ip, 'url': url, 'visibility': ?visibility};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ip: pulumi.decodeInput(map['ip'], pulumi.decodeString),
      url: pulumi.decodeInput(map['url'], pulumi.decodeString),
      visibility: pulumi.decodeOptionalInput(
        map['visibility'],
        pulumi.decodeString,
      ),
    );
  }
}
