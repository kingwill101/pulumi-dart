// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'certificate_response.dart';
import 'dns_updates_response.dart';
import 'status_response.dart';

/// Result data returned by getCustomDomain.
class const GetCustomDomainResult({
  /// Annotations you can add to leave both human- and machine-readable metadata about your `CustomDomain`.
  final Map<String, String>? annotations,

  /// The SSL certificate Hosting has for this custom domain's domain name. For new custom domains, this often represents Hosting's intent to create a certificate, rather than an actual cert. Check the `state` field for more.
  final CertificateResponse? cert,

  /// A field that lets you specify which SSL certificate type Hosting creates for your domain name. Spark plan custom domains only have access to the `GROUPED` cert type, while Blaze plan domains can select any option.
  final String? certPreference,

  /// The custom domain's create time.
  final String? createTime,

  /// The time the `CustomDomain` was deleted; null for custom domains that haven't been deleted. Deleted custom domains persist for approximately 30 days, after which time Hosting removes them completely. To restore a deleted custom domain, make an `UndeleteCustomDomain` request.
  final String? deleteTime,

  /// A string that represents the current state of the `CustomDomain` and allows you to confirm its initial state in requests that would modify it. Use the tag to ensure consistency when making `UpdateCustomDomain`, `DeleteCustomDomain`, and `UndeleteCustomDomain` requests.
  final String? etag,

  /// The minimum time before a soft-deleted `CustomDomain` is completely removed from Hosting; null for custom domains that haven't been deleted.
  final String? expireTime,

  /// The `HostState` of the domain name this `CustomDomain` refers to.
  final String? hostState,

  /// A set of errors Hosting systems encountered when trying to establish Hosting's ability to serve secure content for your domain name. Resolve these issues to ensure your `CustomDomain` behaves properly.
  final List<StatusResponse>? issues,

  /// Labels used for extra metadata and/or filtering.
  final Map<String, String>? labels,

  /// The fully-qualified name of the `CustomDomain`.
  final String? name,

  /// The `OwnershipState` of the domain name this `CustomDomain` refers to.
  final String? ownershipState,

  /// A field that, if true, indicates that Hosting's systems are attmepting to make the custom domain's state match your preferred state. This is most frequently `true` when initially provisioning a `CustomDomain` after a `CreateCustomDomain` request or when creating a new SSL certificate to match an updated `cert_preference` after an `UpdateCustomDomain` request.
  final bool? reconciling,

  /// A domain name that this `CustomDomain` should direct traffic towards. If specified, Hosting will respond to requests against this custom domain with an HTTP 301 code, and route traffic to the specified `redirect_target` instead.
  final String? redirectTarget,

  /// A set of updates you should make to the domain name's DNS records to let Hosting serve secure content on its behalf.
  final DnsUpdatesResponse? requiredDnsUpdates,

  /// The last time the `CustomDomain` was updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'cert': ?cert?.toMap(),
      'certPreference': ?certPreference,
      'createTime': ?createTime,
      'deleteTime': ?deleteTime,
      'etag': ?etag,
      'expireTime': ?expireTime,
      'hostState': ?hostState,
      'issues': ?switch (issues) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<StatusResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'labels': ?labels,
      'name': ?name,
      'ownershipState': ?ownershipState,
      'reconciling': ?reconciling,
      'redirectTarget': ?redirectTarget,
      'requiredDnsUpdates': ?requiredDnsUpdates?.toMap(),
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptional(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      cert: pulumi.decodeNullableObject(
        map['cert'],
        CertificateResponse.fromMap,
      ),
      certPreference: pulumi.decodeOptional(
        map['certPreference'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      deleteTime: pulumi.decodeOptional(map['deleteTime'], pulumi.decodeString),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      expireTime: pulumi.decodeOptional(map['expireTime'], pulumi.decodeString),
      hostState: pulumi.decodeOptional(map['hostState'], pulumi.decodeString),
      issues: pulumi.decodeOptional(
        map['issues'],
        (value) => pulumi.decodeObjectList(value, StatusResponse.fromMap),
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      ownershipState: pulumi.decodeOptional(
        map['ownershipState'],
        pulumi.decodeString,
      ),
      reconciling: pulumi.decodeOptional(map['reconciling'], pulumi.decodeBool),
      redirectTarget: pulumi.decodeOptional(
        map['redirectTarget'],
        pulumi.decodeString,
      ),
      requiredDnsUpdates: pulumi.decodeNullableObject(
        map['requiredDnsUpdates'],
        DnsUpdatesResponse.fromMap,
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
