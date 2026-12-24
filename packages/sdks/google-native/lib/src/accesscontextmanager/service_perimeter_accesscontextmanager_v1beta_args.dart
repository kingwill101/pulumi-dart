// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_perimeter_perimeter_type_accesscontextmanager_v1beta.dart';

/// {@template pulumi_accesscontextmanager_v1beta_service_perimeter_accesscontextmanager_v1beta_args_doc}
/// The set of arguments for ServicePerimeter.
/// {@endtemplate}
/// {@macro pulumi_accesscontextmanager_v1beta_service_perimeter_accesscontextmanager_v1beta_args_doc}
class const ServicePerimeterAccesscontextmanagerV1betaArgs({
  required final pulumi.Input<String> accessPolicyId,

  /// Description of the `ServicePerimeter` and its use. Does not affect behavior.
  final pulumi.Input<String?>? description,

  /// Resource name for the `ServicePerimeter`. Format: `accessPolicies/{access_policy}/servicePerimeters/{service_perimeter}`. The `service_perimeter` component must begin with a letter, followed by alphanumeric characters or `_`. After you create a `ServicePerimeter`, you cannot change its `name`.
  final pulumi.Input<String?>? name,

  /// Perimeter type indicator. A single project is allowed to be a member of single regular perimeter, but multiple service perimeter bridges. A project cannot be a included in a perimeter bridge without being included in regular perimeter. For perimeter bridges, restricted/unrestricted service lists as well as access lists must be empty.
  final pulumi.Input<ServicePerimeterPerimeterTypeAccesscontextmanagerV1beta?>?
  perimeterType,

  /// Human readable title. Must be unique within the Policy.
  final pulumi.Input<String?>? title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessPolicyId': accessPolicyId,
      'description': ?description,
      'name': ?name,
      'perimeterType':
          ?pulumi.Input.mapOptionalInputValue<
            ServicePerimeterPerimeterTypeAccesscontextmanagerV1beta,
            String
          >(perimeterType, (value) => value.wireValue),
      'title': ?title,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessPolicyId: pulumi.decodeInput(
        map['accessPolicyId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      perimeterType: pulumi.decodeEnumOptionalInput(
        map['perimeterType'],
        ServicePerimeterPerimeterTypeAccesscontextmanagerV1beta.fromValue,
      ),
      title: pulumi.decodeOptionalInput(map['title'], pulumi.decodeString),
    );
  }
}
