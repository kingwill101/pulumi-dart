// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_identity_source_identity_center.dart';

class const ApplicationIdentitySource({
  /// IAM Identity Center instance to use as the identity source. See `identityCenter` Block below.
  final pulumi.Input<ApplicationIdentitySourceIdentityCenter?>? identityCenter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identityCenter':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationIdentitySourceIdentityCenter,
            Map<String, dynamic>
          >(identityCenter, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identityCenter: pulumi.decodeOptionalObjectInput(
        map['identityCenter'],
        ApplicationIdentitySourceIdentityCenter.fromMap,
      ),
    );
  }
}
