// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_application_identity_source_identity_center.dart';

class const GetApplicationIdentitySource({
  /// IAM Identity Center instance used as the identity source. See `identityCenter` Block below.
  required final pulumi.Input<List<GetApplicationIdentitySourceIdentityCenter>>
  identityCenters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identityCenters':
          pulumi.Input.mapInputValue<
            List<GetApplicationIdentitySourceIdentityCenter>,
            List<Map<String, dynamic>>
          >(
            identityCenters,
            (value) =>
                pulumi.Input.encodeList<
                  GetApplicationIdentitySourceIdentityCenter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identityCenters: pulumi.decodeInput(
        map['identityCenters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetApplicationIdentitySourceIdentityCenter.fromMap,
        ),
      ),
    );
  }
}
