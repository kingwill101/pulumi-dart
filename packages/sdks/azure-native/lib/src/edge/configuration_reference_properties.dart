// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties for ConfigurationReference Resource
class const ConfigurationReferenceProperties({
  /// ArmId of Configuration resource
  final pulumi.Input<String?>? configurationResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationResourceId': ?configurationResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationResourceId: pulumi.decodeOptionalInput(
        map['configurationResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
