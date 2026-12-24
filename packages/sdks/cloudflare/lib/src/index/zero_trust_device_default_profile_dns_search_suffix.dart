// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ZeroTrustDeviceDefaultProfileDnsSearchSuffix({
  /// A description of the DNS search suffix.
  final pulumi.Input<String?>? description,

  /// The DNS search suffix to append when resolving short hostnames.
  required final pulumi.Input<String> suffix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'description': ?description, 'suffix': suffix};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      suffix: pulumi.decodeInput(map['suffix'], pulumi.decodeString),
    );
  }
}
