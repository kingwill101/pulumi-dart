// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FleetFleetInstanceSet({
  /// The IDs of the instances.
  final pulumi.Input<List<String>?>? instanceIds,

  /// The instance type.
  final pulumi.Input<String?>? instanceType,

  /// Indicates if the instance that was launched is a Spot Instance or On-Demand Instance.
  final pulumi.Input<String?>? lifecycle,

  /// The value is `Windows` for Windows instances. Otherwise, the value is blank.
  final pulumi.Input<String?>? platform,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceIds': ?instanceIds,
      'instanceType': ?instanceType,
      'lifecycle': ?lifecycle,
      'platform': ?platform,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceIds: pulumi.decodeOptionalInput(
        map['instanceIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      instanceType: pulumi.decodeOptionalInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      lifecycle: pulumi.decodeOptionalInput(
        map['lifecycle'],
        pulumi.decodeString,
      ),
      platform: pulumi.decodeOptionalInput(
        map['platform'],
        pulumi.decodeString,
      ),
    );
  }
}
