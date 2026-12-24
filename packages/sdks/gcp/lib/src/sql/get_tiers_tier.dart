// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetTiersTier({
  /// The maximum disk size of this tier in bytes.
  required final pulumi.Input<int> diskQuota,

  /// The maximum ram usage of this tier in bytes.
  required final pulumi.Input<int> ram,

  /// The applicable regions for this tier.
  required final pulumi.Input<List<String>> regions,

  /// An identifier for the machine type, for example, db-custom-1-3840.
  required final pulumi.Input<String> tier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskQuota': diskQuota,
      'ram': ram,
      'regions': regions,
      'tier': tier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskQuota: pulumi.decodeInput(map['diskQuota'], pulumi.decodeInt),
      ram: pulumi.decodeInput(map['ram'], pulumi.decodeInt),
      regions: pulumi.decodeInput(
        map['regions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tier: pulumi.decodeInput(map['tier'], pulumi.decodeString),
    );
  }
}
