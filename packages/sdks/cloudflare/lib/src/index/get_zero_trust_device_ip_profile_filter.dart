// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustDeviceIpProfileFilter({
  /// The number of IP profiles to return per page.
  required final pulumi.Input<int> perPage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'perPage': perPage};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(perPage: pulumi.decodeInput(map['perPage'], pulumi.decodeInt));
  }
}
