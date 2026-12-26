import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_site_domain_get_site_domain_args_doc}
/// Arguments for getSiteDomain.
/// {@endtemplate}
/// {@macro pulumi_index_get_site_domain_get_site_domain_args_doc}
class const GetSiteDomainArgs({
  final pulumi.Input<String?>? deploymentId,
  final pulumi.Input<String?>? projectId,
  required final pulumi.Input<String> siteId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deploymentId': ?deploymentId,
      'projectId': ?projectId,
      'siteId': siteId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deploymentId: pulumi.decodeOptionalInput(
        map['deploymentId'],
        pulumi.decodeString,
      ),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      siteId: pulumi.decodeInput(map['siteId'], pulumi.decodeString),
    );
  }
}
