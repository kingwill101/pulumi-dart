// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WireGroupEndpointInterconnect({
  /// (Optional)
  final pulumi.Input<String?>? interconnect,

  /// The identifier for this object. Format specified above.
  required final pulumi.Input<String> interconnectName,

  /// VLAN tags for the interconnect.
  final pulumi.Input<List<int>?>? vlanTags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'interconnect': ?interconnect,
      'interconnectName': interconnectName,
      'vlanTags': ?vlanTags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      interconnect: pulumi.decodeOptionalInput(
        map['interconnect'],
        pulumi.decodeString,
      ),
      interconnectName: pulumi.decodeInput(
        map['interconnectName'],
        pulumi.decodeString,
      ),
      vlanTags: pulumi.decodeOptionalInput(
        map['vlanTags'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
    );
  }
}
