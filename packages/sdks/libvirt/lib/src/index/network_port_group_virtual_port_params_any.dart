// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NetworkPortGroupVirtualPortParamsAny({
  /// Sets the instance ID for the virtual port parameter.
  final pulumi.Input<String?>? instanceId,

  /// Defines the interface ID for the virtual port parameter.
  final pulumi.Input<String?>? interfaceId,

  /// Configures the manager ID associated with the virtual port parameter.
  final pulumi.Input<double?>? managerId,

  /// Specifies the profile ID for the virtual port parameter.
  final pulumi.Input<String?>? profileId,

  /// Sets the type ID for the virtual port parameter.
  final pulumi.Input<double?>? typeId,

  /// Indicates the version of the type ID for the virtual port parameter.
  final pulumi.Input<double?>? typeIdVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceId': ?instanceId,
      'interfaceId': ?interfaceId,
      'managerId': ?managerId,
      'profileId': ?profileId,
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
      interfaceId: pulumi.decodeOptionalInput(
        map['interfaceId'],
        pulumi.decodeString,
      ),
      managerId: pulumi.decodeOptionalInput(
        map['managerId'],
        pulumi.decodeNumber,
      ),
      profileId: pulumi.decodeOptionalInput(
        map['profileId'],
        pulumi.decodeString,
      ),
      typeId: pulumi.decodeOptionalInput(map['typeId'], pulumi.decodeNumber),
      typeIdVersion: pulumi.decodeOptionalInput(
        map['typeIdVersion'],
        pulumi.decodeNumber,
      ),
    );
  }
}
