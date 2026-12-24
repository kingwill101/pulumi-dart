// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering AwsServiceAccess resources.
class const AwsServiceAccessState({
  /// Date and time that the service was enabled, in RFC 3339 format.
  final pulumi.Input<String?>? dateEnabled,

  /// Service principal of the AWS service to enable. For example, `tagpolicies.tag.amazonaws.com`. Changing this value will force a new resource.
  final pulumi.Input<String?>? servicePrincipal,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dateEnabled': ?dateEnabled,
      'servicePrincipal': ?servicePrincipal,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dateEnabled: pulumi.decodeOptionalInput(
        map['dateEnabled'],
        pulumi.decodeString,
      ),
      servicePrincipal: pulumi.decodeOptionalInput(
        map['servicePrincipal'],
        pulumi.decodeString,
      ),
    );
  }
}
