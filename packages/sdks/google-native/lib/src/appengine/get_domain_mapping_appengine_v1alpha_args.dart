// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appengine_v1alpha_get_domain_mapping_appengine_v1alpha_args_doc}
/// Arguments for getDomainMapping.
/// {@endtemplate}
/// {@macro pulumi_appengine_v1alpha_get_domain_mapping_appengine_v1alpha_args_doc}
class const GetDomainMappingAppengineV1alphaArgs({
  required final pulumi.Input<String> appId,
  required final pulumi.Input<String> domainMappingId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appId': appId,
      'domainMappingId': domainMappingId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appId: pulumi.decodeInput(map['appId'], pulumi.decodeString),
      domainMappingId: pulumi.decodeInput(
        map['domainMappingId'],
        pulumi.decodeString,
      ),
    );
  }
}
