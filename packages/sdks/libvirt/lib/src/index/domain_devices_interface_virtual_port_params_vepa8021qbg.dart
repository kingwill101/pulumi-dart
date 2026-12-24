// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesInterfaceVirtualPortParamsVepa8021qbg({
  /// Sets the instance ID for the VEPA8021QBG virtual port parameters.
  final pulumi.Input<String?>? instanceId,

  /// Specifies the manager ID for the VEPA8021QBG virtual port parameters.
  final pulumi.Input<double?>? managerId,

  /// Sets the type ID for the VEPA8021QBG virtual port parameters.
  final pulumi.Input<double?>? typeId,

  /// Indicates the version of the type ID for the VEPA8021QBG virtual port parameters.
  final pulumi.Input<double?>? typeIdVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceId': ?instanceId,
      'managerId': ?managerId,
      'typeId': ?typeId,
      'typeIdVersion': ?typeIdVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceId: pulumi.decodeOptionalInput(
        map['instanceId'],
        pulumi.decodeString,
      ),
      managerId: pulumi.decodeOptionalInput(
        map['managerId'],
        pulumi.decodeNumber,
      ),
      typeId: pulumi.decodeOptionalInput(map['typeId'], pulumi.decodeNumber),
      typeIdVersion: pulumi.decodeOptionalInput(
        map['typeIdVersion'],
        pulumi.decodeNumber,
      ),
    );
  }
}
