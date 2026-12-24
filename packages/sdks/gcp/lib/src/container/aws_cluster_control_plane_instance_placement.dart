// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AwsClusterControlPlaneInstancePlacement({
  /// The tenancy for the instance. Possible values: TENANCY_UNSPECIFIED, DEFAULT, DEDICATED, HOST
  final pulumi.Input<String?>? tenancy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'tenancy': ?tenancy};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      tenancy: pulumi.decodeOptionalInput(map['tenancy'], pulumi.decodeString),
    );
  }
}
