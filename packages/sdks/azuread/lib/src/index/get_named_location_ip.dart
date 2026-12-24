// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetNamedLocationIp({
  required final pulumi.Input<List<String>> ipRanges,
  required final pulumi.Input<bool> trusted,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ipRanges': ipRanges, 'trusted': trusted};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipRanges: pulumi.decodeInput(
        map['ipRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      trusted: pulumi.decodeInput(map['trusted'], pulumi.decodeBool),
    );
  }
}
