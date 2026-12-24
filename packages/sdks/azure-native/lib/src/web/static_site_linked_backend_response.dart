// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Static Site Linked Backend ARM resource.
class const StaticSiteLinkedBackendResponse({
  /// The resource id of the backend linked to the static site
  final pulumi.Input<String?>? backendResourceId,

  /// The date and time on which the backend was linked to the static site.
  required final pulumi.Input<String> createdOn,

  /// The provisioning state of the linking process.
  required final pulumi.Input<String> provisioningState,

  /// The region of the backend linked to the static site
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendResourceId': ?backendResourceId,
      'createdOn': createdOn,
      'provisioningState': provisioningState,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendResourceId: pulumi.decodeOptionalInput(
        map['backendResourceId'],
        pulumi.decodeString,
      ),
      createdOn: pulumi.decodeInput(map['createdOn'], pulumi.decodeString),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
