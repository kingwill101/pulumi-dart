// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Quota contains the essential parameters needed that can be applied on the resources, methods, API source combination associated with this API product. While Quota is optional, setting it prevents requests from exceeding the provisioned parameters.
class const GoogleCloudApigeeV1Quota({
  /// Time interval over which the number of request messages is calculated.
  required final pulumi.Input<String> interval,

  /// Upper limit allowed for the time interval and time unit specified. Requests exceeding this limit will be rejected.
  required final pulumi.Input<String> limit,

  /// Time unit defined for the `interval`. Valid values include `minute`, `hour`, `day`, or `month`. If `limit` and `interval` are valid, the default value is `hour`; otherwise, the default is null.
  final pulumi.Input<String?>? timeUnit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'interval': interval,
      'limit': limit,
      'timeUnit': ?timeUnit,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      interval: pulumi.decodeInput(map['interval'], pulumi.decodeString),
      limit: pulumi.decodeInput(map['limit'], pulumi.decodeString),
      timeUnit: pulumi.decodeOptionalInput(
        map['timeUnit'],
        pulumi.decodeString,
      ),
    );
  }
}
