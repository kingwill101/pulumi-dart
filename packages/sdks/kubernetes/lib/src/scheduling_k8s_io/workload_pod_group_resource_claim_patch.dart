// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// WorkloadPodGroupResourceClaim references a dynamic resource claim that is shared across pods in the group.
class const WorkloadPodGroupResourceClaimPatch({
  /// name uniquely identifies this resource claim inside the group. This field is required. It must be a DNS_LABEL.
  final pulumi.Input<String?>? name,

  /// resourceClaimName is the name of a ResourceClaim object in the same namespace. This field is optional. If it is not specified, no resource claim is used. If set, it must be a DNS subdomain.
  final pulumi.Input<String?>? resourceClaimName,

  /// resourceClaimTemplateName is the name of a ResourceClaimTemplate object in the same namespace. This field is optional. If it is not specified, no resource claim template is used. If set, it must be a DNS subdomain.
  final pulumi.Input<String?>? resourceClaimTemplateName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'resourceClaimName': ?resourceClaimName,
      'resourceClaimTemplateName': ?resourceClaimTemplateName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceClaimName: pulumi.decodeOptionalInput(
        map['resourceClaimName'],
        pulumi.decodeString,
      ),
      resourceClaimTemplateName: pulumi.decodeOptionalInput(
        map['resourceClaimTemplateName'],
        pulumi.decodeString,
      ),
    );
  }
}
