// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDelegatedServicesDelegatedService({
  /// Date that the account became a delegated administrator for this service.
  required final pulumi.Input<String> delegationEnabledDate,

  /// Name of an AWS service that can request an operation for the specified service.
  required final pulumi.Input<String> servicePrincipal,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'delegationEnabledDate': delegationEnabledDate,
      'servicePrincipal': servicePrincipal,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      delegationEnabledDate: pulumi.decodeInput(
        map['delegationEnabledDate'],
        pulumi.decodeString,
      ),
      servicePrincipal: pulumi.decodeInput(
        map['servicePrincipal'],
        pulumi.decodeString,
      ),
    );
  }
}
