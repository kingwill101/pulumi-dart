// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// WebApplication port mapping.
class const PortMappingResponse({
  /// Gets or sets the External Port.
  final pulumi.Input<int?>? externalPort,

  /// Gets or sets the Internal Port.
  final pulumi.Input<int?>? internalPort,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'externalPort': ?externalPort,
      'internalPort': ?internalPort,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      externalPort: pulumi.decodeOptionalInput(
        map['externalPort'],
        pulumi.decodeInt,
      ),
      internalPort: pulumi.decodeOptionalInput(
        map['internalPort'],
        pulumi.decodeInt,
      ),
    );
  }
}
