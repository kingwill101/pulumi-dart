// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workforce_pool_access_restrictions_allowed_service.dart';

class const WorkforcePoolAccessRestrictions({
  /// Services allowed for web sign-in with the workforce pool.
  /// If not set by default there are no restrictions.
  /// Structure is documented below.
  final pulumi.Input<List<WorkforcePoolAccessRestrictionsAllowedService>?>?
  allowedServices,

  /// Disable programmatic sign-in by disabling token issue via the Security Token API endpoint.
  /// See [Security Token Service API](https://cloud.google.com/iam/docs/reference/sts/rest).
  final pulumi.Input<bool?>? disableProgrammaticSignin,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedServices':
          ?pulumi.Input.mapOptionalInputValue<
            List<WorkforcePoolAccessRestrictionsAllowedService>,
            List<Map<String, dynamic>>
          >(
            allowedServices,
            (value) =>
                pulumi.Input.encodeList<
                  WorkforcePoolAccessRestrictionsAllowedService,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'disableProgrammaticSignin': ?disableProgrammaticSignin,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedServices: pulumi.decodeOptionalInput(
        map['allowedServices'],
        (value) => pulumi.decodeObjectList(
          value,
          WorkforcePoolAccessRestrictionsAllowedService.fromMap,
        ),
      ),
      disableProgrammaticSignin: pulumi.decodeOptionalInput(
        map['disableProgrammaticSignin'],
        pulumi.decodeBool,
      ),
    );
  }
}
