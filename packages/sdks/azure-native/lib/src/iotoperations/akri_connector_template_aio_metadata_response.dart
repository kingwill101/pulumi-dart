// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// AkriConnectorTemplateAioMetadata properties.
class const AkriConnectorTemplateAioMetadataResponse({
  /// The maximum version of AIO required for the connector.
  final pulumi.Input<String?>? aioMaxVersion,

  /// The minimum version of AIO required for the connector.
  final pulumi.Input<String?>? aioMinVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aioMaxVersion': ?aioMaxVersion,
      'aioMinVersion': ?aioMinVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aioMaxVersion: pulumi.decodeOptionalInput(
        map['aioMaxVersion'],
        pulumi.decodeString,
      ),
      aioMinVersion: pulumi.decodeOptionalInput(
        map['aioMinVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
