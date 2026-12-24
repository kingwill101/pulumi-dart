// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_organization_profile_get_organization_profile_args_doc}
/// Arguments for getOrganizationProfile.
/// {@endtemplate}
/// {@macro pulumi_index_get_organization_profile_get_organization_profile_args_doc}
class const GetOrganizationProfileArgs({
  required final pulumi.Input<String> organizationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'organizationId': organizationId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
    );
  }
}
