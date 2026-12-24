// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appplatform_spring_cloud_custom_domain_spring_cloud_custom_domain_args_doc}
/// The set of arguments for SpringCloudCustomDomain.
/// {@endtemplate}
/// {@macro pulumi_appplatform_spring_cloud_custom_domain_spring_cloud_custom_domain_args_doc}
class const SpringCloudCustomDomainArgs({
  /// Specifies the name of the Spring Cloud Certificate that binds to the Spring Cloud Custom Domain. Required when `thumbprint` is specified
  final pulumi.Input<String?>? certificateName,

  /// Specifies the name of the Spring Cloud Custom Domain. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the resource ID of the Spring Cloud Application. Changing this forces a new resource to be created.
  required final pulumi.Input<String> springCloudAppId,

  /// Specifies the thumbprint of the Spring Cloud Certificate that binds to the Spring Cloud Custom Domain. Required when `certificateName` is specified. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? thumbprint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateName': ?certificateName,
      'name': ?name,
      'springCloudAppId': springCloudAppId,
      'thumbprint': ?thumbprint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateName: pulumi.decodeOptionalInput(
        map['certificateName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      springCloudAppId: pulumi.decodeInput(
        map['springCloudAppId'],
        pulumi.decodeString,
      ),
      thumbprint: pulumi.decodeOptionalInput(
        map['thumbprint'],
        pulumi.decodeString,
      ),
    );
  }
}
