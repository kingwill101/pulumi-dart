// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// An option to store configuration into different place
class const ConfigurationStoreResponse({
  /// The app configuration id to store configuration
  final pulumi.Input<String?>? appConfigurationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'appConfigurationId': ?appConfigurationId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appConfigurationId: pulumi.decodeOptionalInput(
        map['appConfigurationId'],
        pulumi.decodeString,
      ),
    );
  }
}
