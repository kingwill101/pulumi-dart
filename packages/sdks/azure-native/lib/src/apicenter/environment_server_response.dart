// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Server information of the environment.
class const EnvironmentServerResponse({
  /// The location of the management portal
  final pulumi.Input<List<String>?>? managementPortalUri,

  /// Type of the server that represents the environment.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managementPortalUri': ?managementPortalUri,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managementPortalUri: pulumi.decodeOptionalInput(
        map['managementPortalUri'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
