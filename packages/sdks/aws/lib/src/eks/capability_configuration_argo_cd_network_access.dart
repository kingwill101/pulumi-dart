// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CapabilityConfigurationArgoCdNetworkAccess({
  /// VPC Endpoint IDs.
  final pulumi.Input<List<String>?>? vpceIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'vpceIds': ?vpceIds};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      vpceIds: pulumi.decodeOptionalInput(
        map['vpceIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
