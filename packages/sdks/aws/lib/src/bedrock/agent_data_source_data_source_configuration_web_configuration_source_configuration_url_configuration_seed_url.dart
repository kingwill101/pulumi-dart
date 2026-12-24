// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentDataSourceDataSourceConfigurationWebConfigurationSourceConfigurationUrlConfigurationSeedUrl({
  /// Seed or starting point URL. Must match the pattern `^https?://[A-Za-z0-9][^\s]*$`.
  final pulumi.Input<String?>? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'url': ?url};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
    );
  }
}
