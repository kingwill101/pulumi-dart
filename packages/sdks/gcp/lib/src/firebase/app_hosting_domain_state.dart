// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_hosting_domain_custom_domain_status.dart';
import 'app_hosting_domain_serve.dart';

/// Input properties used for looking up and filtering AppHostingDomain resources.
class const AppHostingDomainState({
  /// The ID of the Backend that this Domain is associated with
  final pulumi.Input<String?>? backend,

  /// Time at which the domain was created.
  final pulumi.Input<String?>? createTime,

  /// The status of a custom domain's linkage to the Backend.
  /// Structure is documented below.
  final pulumi.Input<List<AppHostingDomainCustomDomainStatus>?>?
  customDomainStatuses,

  /// Time at which the domain was deleted.
  final pulumi.Input<String?>? deleteTime,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Id of the domain to create.
  /// Must be a valid domain name, such as "foo.com"
  final pulumi.Input<String?>? domainId,

  /// Server-computed checksum based on other values; may be sent
  /// on update or delete to ensure operation is done on expected resource.
  final pulumi.Input<String?>? etag,

  /// The location of the Backend that this Domain is associated with
  final pulumi.Input<String?>? location,

  /// Identifier. The resource name of the domain, e.g.
  /// `projects/{project}/locations/{locationId}/backends/{backendId}/domains/{domainId}`
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Time at which a soft-deleted domain will be purged, rendering in
  /// permanently deleted.
  final pulumi.Input<String?>? purgeTime,

  /// The serving behavior of the domain. If specified, the domain will
  /// serve content other than its Backend's live content.
  /// Structure is documented below.
  final pulumi.Input<AppHostingDomainServe?>? serve,

  /// System-assigned, unique identifier.
  final pulumi.Input<String?>? uid,

  /// Time at which the domain was last updated.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backend': ?backend,
      'createTime': ?createTime,
      'customDomainStatuses':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppHostingDomainCustomDomainStatus>,
            List<Map<String, dynamic>>
          >(
            customDomainStatuses,
            (value) =>
                pulumi.Input.encodeList<
                  AppHostingDomainCustomDomainStatus,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'deleteTime': ?deleteTime,
      'deletionPolicy': ?deletionPolicy,
      'domainId': ?domainId,
      'etag': ?etag,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'purgeTime': ?purgeTime,
      'serve':
          ?pulumi.Input.mapOptionalInputValue<
            AppHostingDomainServe,
            Map<String, dynamic>
          >(serve, (value) => value.toMap()),
      'uid': ?uid,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backend: pulumi.decodeOptionalInput(map['backend'], pulumi.decodeString),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      customDomainStatuses: pulumi.decodeOptionalInput(
        map['customDomainStatuses'],
        (value) => pulumi.decodeObjectList(
          value,
          AppHostingDomainCustomDomainStatus.fromMap,
        ),
      ),
      deleteTime: pulumi.decodeOptionalInput(
        map['deleteTime'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      domainId: pulumi.decodeOptionalInput(
        map['domainId'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      purgeTime: pulumi.decodeOptionalInput(
        map['purgeTime'],
        pulumi.decodeString,
      ),
      serve: pulumi.decodeOptionalObjectInput(
        map['serve'],
        AppHostingDomainServe.fromMap,
      ),
      uid: pulumi.decodeOptionalInput(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
