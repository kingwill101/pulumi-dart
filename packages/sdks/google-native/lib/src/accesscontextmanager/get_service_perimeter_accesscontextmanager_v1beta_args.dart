// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_accesscontextmanager_v1beta_get_service_perimeter_accesscontextmanager_v1beta_args_doc}
/// Arguments for getServicePerimeter.
/// {@endtemplate}
/// {@macro pulumi_accesscontextmanager_v1beta_get_service_perimeter_accesscontextmanager_v1beta_args_doc}
class const GetServicePerimeterAccesscontextmanagerV1betaArgs({
  required final pulumi.Input<String> accessPolicyId,
  required final pulumi.Input<String> servicePerimeterId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessPolicyId': accessPolicyId,
      'servicePerimeterId': servicePerimeterId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessPolicyId: pulumi.decodeInput(
        map['accessPolicyId'],
        pulumi.decodeString,
      ),
      servicePerimeterId: pulumi.decodeInput(
        map['servicePerimeterId'],
        pulumi.decodeString,
      ),
    );
  }
}
