// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties describing private cloud availability zone distribution
class const AvailabilityPropertiesResponse({
  /// The secondary availability zone for the private cloud
  final pulumi.Input<int?>? secondaryZone,

  /// The availability strategy for the private cloud
  final pulumi.Input<String?>? strategy,

  /// The primary availability zone for the private cloud
  final pulumi.Input<int?>? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'secondaryZone': ?secondaryZone,
      'strategy': ?strategy,
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      secondaryZone: pulumi.decodeOptionalInput(
        map['secondaryZone'],
        pulumi.decodeInt,
      ),
      strategy: pulumi.decodeOptionalInput(
        map['strategy'],
        pulumi.decodeString,
      ),
      zone: pulumi.decodeOptionalInput(map['zone'], pulumi.decodeInt),
    );
  }
}
