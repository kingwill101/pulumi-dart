// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appplatform_spring_cloud_api_portal_custom_domain_spring_cloud_api_portal_custom_domain_args_doc}
/// The set of arguments for SpringCloudApiPortalCustomDomain.
/// {@endtemplate}
/// {@macro pulumi_appplatform_spring_cloud_api_portal_custom_domain_spring_cloud_api_portal_custom_domain_args_doc}
class const SpringCloudApiPortalCustomDomainArgs({
  /// The name which should be used for this Spring Cloud API Portal Domain. Changing this forces a new Spring Cloud API Portal Domain to be created.
  final pulumi.Input<String?>? name,

  /// The ID of the Spring Cloud API Portal. Changing this forces a new Spring Cloud API Portal Domain to be created.
  required final pulumi.Input<String> springCloudApiPortalId,

  /// Specifies the thumbprint of the Spring Cloud Certificate that binds to the Spring Cloud API Portal Domain.
  final pulumi.Input<String?>? thumbprint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'springCloudApiPortalId': springCloudApiPortalId,
      'thumbprint': ?thumbprint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      springCloudApiPortalId: pulumi.decodeInput(
        map['springCloudApiPortalId'],
        pulumi.decodeString,
      ),
      thumbprint: pulumi.decodeOptionalInput(
        map['thumbprint'],
        pulumi.decodeString,
      ),
    );
  }
}
